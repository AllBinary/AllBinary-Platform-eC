#!/usr/bin/env bash

# Checks the eC (Ecere) sources the eC converter generated: every project file goes through the Ecere precompiler (ecp),
# the compiler to C (ecc) and the C compiler (TDM gcc -c), then the static initializers of the project run.
# eC imports a module by its file name and cyclic imports only work when every file is in one folder, so the hand written
# runtime, the sources of the dependencies (META-INF/ec/src of their jars) and the project are copied into one flat
# folder (a project file replaces a dependency file of the same name, like the Java class path). An import of a file that
# is not there (an optional Maven dependency of a dependency, or a name that is not a class) is removed; an import of a
# flattened member class Outer_Inner imports Outer. ecp writes the symbols of every file, then each project file is
# compiled.
# A project file fails on an ecc error, a gcc error, or an ecc warning that is a missing declaration (an undefined
# function, an undeclared class, a member that is not there, a wrong argument count).
# Static initializers (Tier 3): the files the project files reach through their imports (and the runtime) are compiled
# too, ecs writes the module loader, and the program is linked with ecereCOM (the Ecere class system only: ecere.dll has
# a Thread and a Date of its own that the runtime classes would redefine) into allbinary_ec_clinits.exe. Its main
# (jrunclinits.ec, written here) runs Class_jclinit of every class of the project (name order), each in a try frame: a
# Java exception it leaves (a null dereference is a NullPointerException, an integer division by zero an
# ArithmeticException: JR_installSignals) prints "eC static initializer X left exception E (reset)" and the run goes on;
# then "eC static initializers run: N (K left an exception)". A link error, a crash, an exit code other than 0, a run
# over 120 s or a missing count line fails the project.
# The project sources are copied to <output>/src for the dependent projects.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir sdk_dir "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$5"
sdk_dir="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"

fail() {
    echo "eC build failed: $1" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
    exit 0
}

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$object_dir/flat" "$object_dir/obj"

if [ ! -d "$source_dir" ]; then
    echo "No eC sources: $source_dir"
    exit 0
fi

# The Ecere tools are Windows programs: ecp runs the C preprocessor "gcc", which must be the TDM gcc of the SDK
export PATH="$sdk_dir/bin:$sdk_dir/tdm/bin:$PATH"
ecp="$sdk_dir/bin/ecp.exe"
ecc="$sdk_dir/bin/ecc.exe"
gcc="$sdk_dir/tdm/bin/gcc.exe"
[ -x "$ecp" ] && [ -x "$ecc" ] && [ -x "$gcc" ] || fail "no Ecere SDK at $sdk_dir"

flat="$object_dir/flat"
# The runtime (one or more folders separated by ;)
IFS=';' read -r -a runtime_dirs <<< "$runtime_dir"
for directory in "${runtime_dirs[@]}"; do
    directory="$(cygpath -u "$directory")"
    [ -d "$directory" ] || fail "no runtime folder $directory"
    find "$directory" -type f \( -name '*.ec' -o -name '*.eh' \) -exec cp -t "$flat/" {} +
done
# The dependencies
if [ -d "$dependency_dir/src" ]; then
    find "$dependency_dir/src" -maxdepth 1 -type f -name '*.ec' -exec cp -t "$flat/" {} +
fi
# A file more dependency modules have (all dependency jars are unpacked into one folder, so a class of a platform variant
# and of a No*/Null*/None* stub or of TempBase and J2MEOnly is only told apart under modules/<artifactId>): the one of a
# module that is not a stub, else the one with more members (a superset satisfies code written against the smaller one),
# as GNU Awk and Goose
if [ -d "$dependency_dir/modules" ]; then
    perl -e '
        use strict;
        my ($modules, $target) = @ARGV;
        my %candidates;
        opendir(my $dir, $modules) or exit 0;
        my @names = sort grep { !/^\./ && -d "$modules/$_" } readdir($dir);
        closedir($dir);
        for my $module (@names) {
            opendir(my $sub, "$modules/$module") or next;
            push @{$candidates{$_}}, $module for grep { /\.ec$/ } readdir($sub);
            closedir($sub);
        }
        sub stub { return $_[0] =~ /^(No|Null|None)[A-Z]/ ? 1 : 0; }
        sub members {
            my ($file) = @_;
            open(my $in, "<", $file) or return 0;
            my $count = 0;
            while (my $line = <$in>) { $count++ if $line =~ /^(   (virtual )?)?[A-Za-z_][A-Za-z0-9_ *]* [A-Za-z_][A-Za-z0-9_]*\(/; }
            close($in);
            return $count;
        }
        for my $name (sort keys %candidates) {
            my @list = @{$candidates{$name}};
            next if @list < 2;
            my $best = $list[0];
            for my $module (@list[1..$#list]) {
                my ($a, $b) = (stub($best), stub($module));
                if ($a != $b) {
                    $best = $module if $a;
                } elsif (members("$modules/$module/$name") > members("$modules/$best/$name")) {
                    $best = $module;
                }
            }
            print "eC duplicate file $name: using $best (of @list)\n";
            system("cp", "$modules/$best/$name", "$target/$name");
        }
    ' "$dependency_dir/modules" "$flat"
fi
# The project: one file per class name (also under modules/<artifactId> for the dependent projects)
mkdir -p "$output_dir/modules/$artifact"
project_list="$object_dir/project.txt"
: > "$project_list"
while IFS= read -r -d '' file; do
    name="$(basename "$file")"
    if grep -qx "$name" "$project_list"; then
        echo "eC duplicate class file name in the project: $file"
    fi
    echo "$name" >> "$project_list"
    cp "$file" "$flat/$name"
    cp "$file" "$output_dir/src/$name"
    cp "$file" "$output_dir/modules/$artifact/$name"
done < <(find "$source_dir" -type f -name '*.ec' -print0 | sort -z)
project_count="$(wc -l < "$project_list")"
echo "eC sources: $project_count project, $(ls "$flat" | grep -c '\.ec$') with the runtime and dependencies"
[ "$project_count" -gt 0 ] || exit 0

# Imports of files that are not there
cd "$flat" || exit 1
ls *.ec | sed 's/\.ec$//' > "$object_dir/modules.txt"
perl -i -e '
    my %have; open(my $list, "<", $ARGV[0]) or die; while (<$list>) { chomp; $have{$_} = 1; } close($list); shift @ARGV;
    while (<>) {
        if (/^import "([A-Za-z0-9_]+)"\s*$/) {
            my $name = $1;
            if (!$have{$name}) {
                my $outer = $name; $outer =~ s/_.*//;
                if ($outer ne $name && $have{$outer}) { $_ = "import \"$outer\"\n"; } else { $_ = "// import \"$name\" (not in this build)\n"; }
            }
        }
        print;
    }' "$object_dir/modules.txt" *.ec

# The symbols of every file (ecp does not fail on errors, ecc reports them), 4 at a time (ecp reads only its file: the
# symbols are the same as one at a time)
export ecp ecc gcc
export ec_cflags="$7"
ls *.ec | xargs -P "${EC_JOBS:-4}" -I{} bash -c 'f="$1"; "$ecp" -cpp gcc -I. -c "$f" -o "../obj/${f%.ec}.sym" -symbols ../obj > /dev/null 2>&1' _ {}

# Each project file: ecc then gcc -c, 4 at a time; the problems of a file go to ../obj/<file>.serious
check_file() {
    local name="$1"
    local base="${name%.ec}"
    local output status serious gcc_output
    output="$("$ecc" -cpp gcc -I. -c "$name" -o "../obj/$base.c" -symbols ../obj 2>&1)"
    status=$?
    # The missing declarations ecc only warns about. An undeclared class that the file does not name comes from the
    # declarations of a dependency (a field type of an optional dependency of it), which Java does not need either.
    serious="$(echo "$output" | grep -E 'error:|undefined; assuming extern|Undeclared class|couldn.t find member|not enough arguments|too many arguments|unresolved identifier' | while IFS= read -r line; do
        undeclared="$(echo "$line" | sed -n 's/.*Undeclared class \([A-Za-z0-9_]*\).*/\1/p')"
        if [ -n "$undeclared" ] && ! grep -qw "$undeclared" "$name"; then continue; fi
        echo "$line"
    done)"
    # ecp writes no symbols for some files without a message: a file that declares a class must have them
    if grep -q '^public class ' "$name" && ! grep -q 'Defined Classes' "../obj/$base.sym" 2>/dev/null; then
        serious="$serious
$name: ecp wrote no class symbols (an eC construct ecp can not parse)"
    fi
    # A failed ecc without an error line (a crash) fails the file too
    if [ "$status" != "0" ] && [ -z "$serious" ]; then
        serious="$name: ecc exit $status without an error message"
    fi
    if [ ! -s "../obj/$base.c" ] && [ -z "$serious" ]; then
        serious="$name: ecc wrote no C file"
    fi
    if [ "$status" = "0" ] && [ -z "$serious" ]; then
        # An integer used as a pointer (or the reverse) is an error: ecc reads an unknown type of another module as a class
        # shellcheck disable=SC2086
        gcc_output="$("$gcc" -c $ec_cflags -Werror=int-conversion -Werror=incompatible-pointer-types -Werror=implicit-function-declaration -Wno-pointer-sign -Wno-discarded-qualifiers "../obj/$base.c" -o "../obj/$base.o" 2>&1)"
        if [ $? -ne 0 ]; then
            serious="$(echo "$gcc_output" | grep -E 'error:' | head -20)"
            [ -z "$serious" ] && serious="$gcc_output"
            rm -f "../obj/$base.o"
        fi
    fi
    printf '%s' "$serious" > "../obj/$base.serious"
}
export -f check_file
xargs -P "${EC_JOBS:-4}" -I{} bash -c 'check_file "$1"' _ {} < "$project_list"

errors=0
failed_files=""
log="$object_dir/check.log"
: > "$log"
while IFS= read -r name; do
    base="${name%.ec}"
    if [ ! -e "../obj/$base.serious" ]; then
        serious="$name: not checked"
    else
        serious="$(cat "../obj/$base.serious")"
    fi
    if [ -n "$serious" ]; then
        errors=$((errors + 1))
        failed_files="$failed_files $name"
        echo "== $name" >> "$log"
        echo "$serious" >> "$log"
    fi
done < "$project_list"

if [ "$errors" -gt 0 ]; then
    head -c 20000 "$log"
    fail "$errors of $project_count files of $artifact:$failed_files"
fi
echo "eC check passed: $project_count files of $artifact"

# ===== The static initializers =====
cd "$flat" || exit 1
obj="$object_dir/obj"
clinit_list="$object_dir/clinits.txt"
# Every converted class has Class_jclinit (a member class Outer_Inner is in the file of Outer)
while IFS= read -r name; do
    grep -h -o -E '^void [A-Za-z0-9_]+_jclinit\(\)' "$name" | sed -E 's/^void ([A-Za-z0-9_]+)_jclinit\(\)$/\1/'
done < "$project_list" | LC_ALL=C sort -u > "$clinit_list"
runner=jrunclinits
if [ -e "$runner.ec" ]; then
    fail "a file $runner.ec is in the flat folder of $artifact"
fi
perl -e '
    my ($projectList, $clinitList) = @ARGV;
    open(my $list, "<", $projectList) or die; my @modules = map { chomp; s/\.ec$//; $_ } <$list>; close($list);
    open($list, "<", $clinitList) or die; my @classes = map { chomp; $_ } <$list>; close($list);
    print "// Runs the static initializer of every class of the project (written by build-cygwin.sh)\n";
    print "#include <stdio.h>\n#include <setjmp.h>\nimport \"allbinary_java\"\n";
    print "import \"$_\"\n" for @modules;
    print "void ${_}_jclinit();\n" for @classes;
    print "static int jrCount;\nstatic int jrLeft;\n";
    print "static void jrRun(const char * name, void (* initializer)())\n{\n   JR_Frame frame;\n   JR_push(&frame);\n";
    print "   if(setjmp(frame.buf) == 0)\n   {\n      initializer();\n      JR_pop(&frame);\n   }\n   else\n   {\n";
    print "      printf(\"eC static initializer %s left exception %s (reset)\\n\", name, frame.exception ? frame.exception.toString().cstr() : \"null\");\n";
    print "      jrLeft++;\n   }\n   jrCount++;\n   fflush(stdout);\n}\n";
    print "class JRClinitRunnerApplication : Application\n{\n   void Main()\n   {\n      JR_installSignals();\n";
    print "      jrRun(\"$_\", ${_}_jclinit);\n" for @classes;
    print "      printf(\"eC static initializers run: %d (%d left an exception)\\n\", jrCount, jrLeft);\n      fflush(stdout);\n   }\n}\n";
' "$project_list" "$clinit_list" > "$runner.ec"
cp "$runner.ec" "$object_dir/$runner.ec"
"$ecp" -cpp gcc -I. -c "$runner.ec" -o "../obj/$runner.sym" -symbols ../obj > /dev/null 2>&1
# The modules the runner reaches through the imports
perl -e '
    my %seen; my @queue = ($ARGV[0]);
    while (@queue) {
        my $module = shift @queue;
        next if $seen{$module}++;
        open(my $file, "<", "$module.ec") or next;
        while (<$file>) { push @queue, $1 if /^import "([A-Za-z0-9_]+)"\s*$/; }
        close($file);
    }
    print "$_\n" for sort keys %seen;' "$runner" > "$object_dir/reached.txt"
echo "eC static initializers: $(wc -l < "$clinit_list") classes, $(wc -l < "$object_dir/reached.txt") modules to link"
# Each reached module not compiled yet (the runner, the runtime, the dependency files): ecc then gcc -c, 4 at a time
export ecc gcc
export ec_cflags="$7"
compile_module() {
    local base="$1"
    [ -s "../obj/$base.o" ] && return 0
    if ! "$ecc" -cpp gcc -I. -c "$base.ec" -o "../obj/$base.c" -symbols ../obj > "../obj/$base.ecc.log" 2>&1 || [ ! -s "../obj/$base.c" ]; then
        echo "eC static initializers: ecc failed on $base.ec: $(grep -m 3 -E 'error' "../obj/$base.ecc.log" | tr '\n' ' ')"
        return 0
    fi
    # shellcheck disable=SC2086
    if ! "$gcc" -c $ec_cflags -w "../obj/$base.c" -o "../obj/$base.o" > "../obj/$base.gcc.log" 2>&1; then
        echo "eC static initializers: gcc failed on $base.c: $(grep -m 3 'error' "../obj/$base.gcc.log" | tr '\n' ' ')"
    fi
}
export -f compile_module
compile_output="$(xargs -P "${EC_JOBS:-4}" -I{} bash -c 'compile_module "$1"' _ {} < "$object_dir/reached.txt")"
if [ -n "$compile_output" ]; then
    echo "$compile_output" | head -40
    fail "the static initializer program of $artifact does not compile"
fi
# The module loader (ecs) and the link
(cd ../obj && sed 's/$/.sym/' "$object_dir/reached.txt" > ecs_inputs.txt && sed 's/$/.imp/' "$object_dir/reached.txt" >> ecs_inputs.txt && \
    "$sdk_dir/bin/ecs.exe" -console @ecs_inputs.txt -symbols . -o "$runner.main.ec") > "$object_dir/ecs.log" 2>&1 || { cat "$object_dir/ecs.log"; fail "ecs failed for $artifact"; }
(cd ../obj && "$ecp" -cpp gcc -I../flat -c "$runner.main.ec" -o "$runner.main.sym" -symbols . && \
    "$ecc" -cpp gcc -I../flat -c "$runner.main.ec" -o "$runner.main.c" -symbols . && \
    "$gcc" -c $ec_cflags -w "$runner.main.c" -o "$runner.main.o") > "$object_dir/main.log" 2>&1 || { head -40 "$object_dir/main.log"; fail "the module loader of $artifact does not compile"; }
exe="allbinary_ec_clinits.exe"
(cd ../obj && sed 's/$/.o/' "$object_dir/reached.txt" > link_inputs.txt && echo "$runner.main.o" >> link_inputs.txt && \
    "$gcc" -o "$exe" @link_inputs.txt -L"$(cygpath -w "$sdk_dir/bin")" -lecereCOM -lm) > "$object_dir/link.log" 2>&1 || { head -40 "$object_dir/link.log"; fail "the static initializer program of $artifact does not link"; }
(cd ../obj && timeout 120 "./$exe" < /dev/null) > "$object_dir/clinits_run.log" 2>&1
run_status=$?
tr -d '\r' < "$object_dir/clinits_run.log" > "$object_dir/clinits_run_lf.log"
grep -E '^eC static initializer .* \(reset\)$' "$object_dir/clinits_run_lf.log" | head -100
count_line="$(grep -E '^eC static initializers run: [0-9]+ \([0-9]+ left an exception\)$' "$object_dir/clinits_run_lf.log" | tail -1)"
if [ "$run_status" != "0" ] || [ -z "$count_line" ]; then
    grep -v -E '^eC static initializer .* \(reset\)$' "$object_dir/clinits_run_lf.log" | tail -20 | cut -c1-300
    [ -z "$count_line" ] && echo "eC static initializers: no count line (run exit $run_status)"
    fail "the static initializers of $artifact did not run (exit $run_status)"
fi
echo "$count_line"
