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
# then "eC static initializers key: <key>" and "eC static initializers run: N (K left an exception)".
# eC integration s1 (real run check, Teal/C3 standard): the key is 32 random hex digits made for this build only; the
# script prints "eC static initializers to run: N" (N = the classes with a static initializer) and the run passes only
# when the program exits 0 within EC_RUN_TIMEOUT (default 600 s) and its last two non-empty output lines (stdout and
# stderr, CR removed) are exactly the key line and the count line with this N and K = the number of report lines it
# printed. A crash fails: jrcrash.c (written here, a vectored exception handler) ends the program with exit 3 on an
# access violation that is not a null dereference (an address in the first or last 64 KB), a stack overflow, an
# integer overflow trap, an illegal instruction or any other fatal Windows exception before the Java handlers see it.
# A link error, an ecc/gcc error of a reached file, a generator error, an exit inside an initializer (no key line), a
# timeout, a missing or wrong count line fails the project. No retries.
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
# eC integration s1: Windows file names ignore case, so two classes whose names differ only in case (SWT graphics.Point and
# internal.win32.POINT) were one file and every user of the lost one failed far away; such a clash, inside the project or
# with a runtime or dependency file, and a repeated project file name fail now
clashes=""
while IFS= read -r -d '' file; do
    name="$(basename "$file")"
    if grep -qFix "$name" "$project_list"; then
        echo "eC duplicate class file name in the project: $file ($(grep -Fix "$name" "$project_list" | head -1))"
        clashes="$clashes $name"
    elif [ -e "$flat/$name" ]; then
        existing="$(ls "$flat" | grep -Fix "$name" | head -1)"
        if [ "$existing" != "$name" ]; then
            echo "eC class file name differs only in case from the runtime or dependency file $existing: $file"
            clashes="$clashes $name"
        fi
    fi
    echo "$name" >> "$project_list"
    cp "$file" "$flat/$name"
    cp "$file" "$output_dir/src/$name"
    cp "$file" "$output_dir/modules/$artifact/$name"
done < <(find "$source_dir" -type f -name '*.ec' -print0 | sort -z)
[ -z "$clashes" ] || fail "class file names of $artifact clash (same name or only the case differs):$clashes"
project_count="$(wc -l < "$project_list")"
echo "eC sources: $project_count project, $(ls "$flat" | grep -c '\.ec$') with the runtime and dependencies"
[ "$project_count" -gt 0 ] || exit 0

# Imports of files that are not there
cd "$flat" || exit 1
for f in *.ec; do echo "${f%.ec}"; done > "$object_dir/modules.txt"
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
# eC integration s6: the Ecere tools and gcc are Windows programs, so a path over MAX_PATH (259 characters) is silently
# not opened: ecp of a deep module (microemu-jsr-135-no-javax in a scratch copy) wrote no .sym for every file whose name
# made "<flat>\..\obj\<name>.sym" longer than 259 characters, with no message and exit 0, and the users of those classes
# failed far away ("Couldn't open ..\obj\X.sym"). The tools now get the absolute Windows obj folder (no "flat\..\"), a
# module whose folder plus its longest file name is still too long fails here, ecp's output is kept in ../obj/<name>.ecp.log,
# and a file without a .sym after ecp fails the module with that output. No retries.
flat_windows="$(cygpath -w "$flat")"
obj_windows="$(cygpath -w "$object_dir/obj")"
longest_name="$(ls *.ec | perl -ne 'chomp; s/\.ec$//; $m = length($_) if length($_) > $m; END { print $m + 0 }')"
if [ $(( ${#flat_windows} + longest_name + 4 )) -gt 259 ] || [ $(( ${#obj_windows} + longest_name + 5 )) -gt 259 ]; then
    fail "the folder $flat_windows (${#flat_windows} characters) and the longest file name ($longest_name characters) of $artifact are over the Windows path limit of 259 characters"
fi
export ecp ecc gcc obj_windows
export ec_cflags="$7"
ls *.ec | xargs -P "${EC_JOBS:-4}" -I{} bash -c 'f="$1"; "$ecp" -cpp gcc -I. -c "$f" -o "$obj_windows\\${f%.ec}.sym" -symbols "$obj_windows" > "../obj/${f%.ec}.ecp.log" 2>&1; echo "ecp exit $?" >> "../obj/${f%.ec}.ecp.log"' _ {}
ec_count=0
sym_missing=""
for f in *.ec; do
    ec_count=$((ec_count + 1))
    [ -e "../obj/${f%.ec}.sym" ] || sym_missing="$sym_missing ${f%.ec}"
done
if [ -n "$sym_missing" ]; then
    missing_count="$(echo $sym_missing | wc -w)"
    for base in $(echo $sym_missing | tr ' ' '\n' | head -20); do
        echo "== ecp output of $base.ec (no $base.sym):"
        head -c 2000 "../obj/$base.ecp.log"
    done
    fail "ecp wrote no symbol file for $missing_count of $ec_count files of $artifact:$sym_missing"
fi
echo "eC symbols: $ec_count of $ec_count files"

# Each project file: ecc then gcc -c, 4 at a time; the problems of a file go to ../obj/<file>.serious
check_file() {
    local name="$1"
    local base="${name%.ec}"
    local output status serious gcc_output
    output="$("$ecc" -cpp gcc -I. -c "$name" -o "$obj_windows\\$base.c" -symbols "$obj_windows" 2>&1)"
    status=$?
    # The missing declarations ecc only warns about. An undeclared class that the file does not name comes from the
    # declarations of a dependency (a field type of an optional dependency of it), which Java does not need either.
    serious="$(echo "$output" | grep -E 'error:|undefined; assuming extern|Undeclared class|couldn.t find member|not enough arguments|too many arguments|unresolved identifier' | while IFS= read -r line; do
        undeclared=""
        if [[ "$line" =~ Undeclared\ class\ ([A-Za-z0-9_]*) ]]; then undeclared="${BASH_REMATCH[1]}"; fi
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
        gcc_output="$("$gcc" -c $ec_cflags -Werror=int-conversion -Werror=incompatible-pointer-types -Werror=implicit-function-declaration -Wno-pointer-sign -Wno-discarded-qualifiers "$obj_windows\\$base.c" -o "$obj_windows\\$base.o" 2>&1)"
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
    perl -ne 'print "$1\n" if /^void ([A-Za-z0-9_]+)_jclinit\(\)/' "$name"
done < "$project_list" | LC_ALL=C sort -u > "$clinit_list"
runner=jrunclinits
crash=jrcrash
if [ -e "$runner.ec" ] || [ -e "$crash.c" ]; then
    fail "a file $runner.ec or $crash.c is in the flat folder of $artifact"
fi
# The key of this build only (32 random hex digits)
key="$(perl -e 'open(my $r, "<", "/dev/urandom") or exit 1; binmode($r); my $n = read($r, my $b, 16); exit 1 unless $n == 16; print unpack("H*", $b);')"
[[ "$key" =~ ^[0-9a-f]{32}$ ]] || fail "no random key for the static initializer program of $artifact"
clinit_count="$(wc -l < "$clinit_list")"
perl -e '
    my ($projectList, $clinitList, $key) = @ARGV;
    open(my $list, "<", $projectList) or die; my @modules = map { chomp; s/\.ec$//; $_ } <$list>; close($list);
    open($list, "<", $clinitList) or die; my @classes = map { chomp; $_ } <$list>; close($list);
    print "// Runs the static initializer of every class of the project (written by build-cygwin.sh)\n";
    print "#include <stdio.h>\n#include <setjmp.h>\nimport \"allbinary_java\"\n";
    print "import \"$_\"\n" for @modules;
    print "void ${_}_jclinit();\n" for @classes;
    print "void JR_installCrashHandler();\n";
    print "static int jrCount;\nstatic int jrLeft;\n";
    print "static void jrRun(const char * name, void (* initializer)())\n{\n   JR_Frame frame;\n   JR_push(&frame);\n";
    print "   if(setjmp(frame.buf) == 0)\n   {\n      initializer();\n      JR_pop(&frame);\n   }\n   else\n   {\n";
    print "      fflush(stdout);\n      fflush(stderr);\n";
    print "      printf(\"eC static initializer %s left exception %s (reset)\\n\", name, frame.exception ? frame.exception.toString().cstr() : \"null\");\n";
    print "      jrLeft++;\n   }\n   jrCount++;\n   fflush(stdout);\n   fflush(stderr);\n}\n";
    print "class JRClinitRunnerApplication : Application\n{\n   void Main()\n   {\n      JR_installCrashHandler();\n      JR_installSignals();\n";
    print "      jrRun(\"$_\", ${_}_jclinit);\n" for @classes;
    print "      fflush(stdout);\n      fflush(stderr);\n";
    print "      printf(\"\\neC static initializers key: $key\\n\");\n";
    print "      printf(\"eC static initializers run: %d (%d left an exception)\\n\", jrCount, jrLeft);\n      fflush(stdout);\n   }\n}\n";
' "$project_list" "$clinit_list" "$key" > "$runner.ec" || fail "the static initializer runner generator failed for $artifact"
grep -q "^      printf(\"eC static initializers run: " "$runner.ec" || fail "the static initializer runner of $artifact was not written"
# The crash handler (plain C, compiled by gcc)
perl -e '
    print "/* A crash of the static initializer program fails the build (written by build-cygwin.sh) */\n";
    print "#include <windows.h>\n";
    print "static void jrCrash(const char * text, int code)\n{\n   DWORD written;\n   HANDLE out = GetStdHandle(STD_ERROR_HANDLE);\n";
    print "   WriteFile(out, text, (DWORD)lstrlenA(text), &written, NULL);\n   TerminateProcess(GetCurrentProcess(), (UINT)code);\n}\n";
    print "static LONG CALLBACK jrVectoredHandler(PEXCEPTION_POINTERS pointers)\n{\n";
    print "   DWORD code = pointers->ExceptionRecord->ExceptionCode;\n";
    print "   if(code == EXCEPTION_ACCESS_VIOLATION)\n   {\n";
    print "      ULONG_PTR address = pointers->ExceptionRecord->NumberParameters > 1 ? pointers->ExceptionRecord->ExceptionInformation[1] : 0;\n";
    print "      /* a null dereference (a field or a vtable read of null, an array header before null): the SIGSEGV handler throws NullPointerException */\n";
    print "      if(address < (ULONG_PTR)0x10000 || address >= (ULONG_PTR)0 - (ULONG_PTR)0x10000) return EXCEPTION_CONTINUE_SEARCH;\n";
    print "      jrCrash(\"\\neC crash: access violation (not a null dereference)\\n\", 3);\n   }\n";
    print "   /* an integer division by zero: the SIGFPE handler throws ArithmeticException */\n";
    print "   if(code == EXCEPTION_INT_DIVIDE_BY_ZERO) return EXCEPTION_CONTINUE_SEARCH;\n";
    print "   if(code == EXCEPTION_STACK_OVERFLOW) jrCrash(\"\\neC crash: stack overflow\\n\", 3);\n";
    print "   if((code & 0xF0000000) == 0xC0000000)\n   {\n";
    print "      static char text[] = \"\\neC crash: exception 0x00000000\\n\";\n      int digit;\n";
    print "      for(digit = 0; digit < 8; digit++) text[30 - digit] = \"0123456789ABCDEF\"[(code >> (4 * digit)) & 15];\n      jrCrash(text, 3);\n   }\n";
    print "   return EXCEPTION_CONTINUE_SEARCH;\n}\n";
    print "void JR_installCrashHandler(void)\n{\n   AddVectoredExceptionHandler(1, jrVectoredHandler);\n}\n";
' > "$object_dir/$crash.c" || fail "the crash handler generator failed for $artifact"
cp "$runner.ec" "$object_dir/$runner.ec"
echo "eC static initializers to run: $clinit_count"
"$ecp" -cpp gcc -I. -c "$runner.ec" -o "$obj_windows\\$runner.sym" -symbols "$obj_windows" > "../obj/$runner.ecp.log" 2>&1
[ -e "../obj/$runner.sym" ] || { head -c 2000 "../obj/$runner.ecp.log"; fail "ecp wrote no symbol file for $runner.ec of $artifact"; }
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
    if ! "$ecc" -cpp gcc -I. -c "$base.ec" -o "$obj_windows\\$base.c" -symbols "$obj_windows" > "../obj/$base.ecc.log" 2>&1 || [ ! -s "../obj/$base.c" ]; then
        echo "eC static initializers: ecc failed on $base.ec: $(grep -m 3 -E 'error' "../obj/$base.ecc.log" | tr '\n' ' ')"
        return 0
    fi
    # shellcheck disable=SC2086
    if ! "$gcc" -c $ec_cflags -w "$obj_windows\\$base.c" -o "$obj_windows\\$base.o" >"../obj/$base.gcc.log" 2>&1; then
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
{ while IFS= read -r m; do echo "$m.sym"; done < "$object_dir/reached.txt"; while IFS= read -r m; do echo "$m.imp"; done < "$object_dir/reached.txt"; } > ../obj/ecs_inputs.txt
(cd ../obj && "$sdk_dir/bin/ecs.exe" -console @ecs_inputs.txt -symbols . -o "$runner.main.ec") > "$object_dir/ecs.log" 2>&1 || { cat "$object_dir/ecs.log"; fail "ecs failed for $artifact"; }
(cd ../obj && "$ecp" -cpp gcc -I"$flat_windows" -c "$runner.main.ec" -o "$runner.main.sym" -symbols . && \
    "$ecc" -cpp gcc -I"$flat_windows" -c "$runner.main.ec" -o "$runner.main.c" -symbols . && \
    "$gcc" -c $ec_cflags -w "$runner.main.c" -o "$runner.main.o") > "$object_dir/main.log" 2>&1 || { head -40 "$object_dir/main.log"; fail "the module loader of $artifact does not compile"; }
exe="allbinary_ec_clinits.exe"
# shellcheck disable=SC2086
"$gcc" -c $ec_cflags -Wall -Werror=implicit-function-declaration "../$crash.c" -o "../obj/$crash.o" > "$object_dir/crash.log" 2>&1 || { head -40 "$object_dir/crash.log"; fail "the crash handler of $artifact does not compile"; }
{ while IFS= read -r m; do echo "$m.o"; done < "$object_dir/reached.txt"; echo "$runner.main.o"; echo "$crash.o"; } > ../obj/link_inputs.txt
(cd ../obj && "$gcc" -o "$exe" @link_inputs.txt -L"$(cygpath -w "$sdk_dir/bin")" -lecereCOM -lm) > "$object_dir/link.log" 2>&1 || { head -40 "$object_dir/link.log"; fail "the static initializer program of $artifact does not link"; }
[ -s "../obj/$exe" ] || fail "the static initializer program of $artifact was not written"
(cd ../obj && timeout -k 10 "${EC_RUN_TIMEOUT:-600}" "./$exe" < /dev/null) > "$object_dir/clinits_run.log" 2>&1
run_status=$?
tr -d '\r' < "$object_dir/clinits_run.log" > "$object_dir/clinits_run_lf.log"
# The report lines the program printed (first line of each: a message can span lines) and its last two non-empty lines
report_count="$(grep -c -E '^eC static initializer [A-Za-z0-9_]+ left exception ' "$object_dir/clinits_run_lf.log")"
grep -E '^eC static initializer [A-Za-z0-9_]+ left exception ' "$object_dir/clinits_run_lf.log" | head -100
expected_key="eC static initializers key: $key"
expected_count="eC static initializers run: $clinit_count ($report_count left an exception)"
last_lines="$(perl -ne 'chomp; push @l, $_ if /\S/; END { print join("\n", @l[-2..-1]) if @l >= 2; print $l[0] if @l == 1; }' "$object_dir/clinits_run_lf.log")"
if [ "$run_status" != "0" ] || [ "$last_lines" != "$expected_key
$expected_count" ]; then
    grep -v -E '^eC static initializer [A-Za-z0-9_]+ left exception ' "$object_dir/clinits_run_lf.log" | tail -20 | perl -pe '$_ = substr($_, 0, 300) . "\n" if length($_) > 301'
    [ "$run_status" = "124" ] && echo "eC static initializers: timeout after ${EC_RUN_TIMEOUT:-600} s"
    echo "eC static initializers: the last two lines are not the key line and \"$expected_count\" (run exit $run_status)"
    fail "the static initializers of $artifact did not run (exit $run_status)"
fi
echo "$expected_count"
echo "eC run checked: $artifact $clinit_count initializers, $report_count left an exception"
