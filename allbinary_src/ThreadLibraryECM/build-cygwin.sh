#!/usr/bin/env bash

# Checks the eC (Ecere) sources the eC converter generated: every project file goes through the Ecere precompiler (ecp),
# the compiler to C (ecc) and the C compiler (TDM gcc -c). No executable is made.
# eC imports a module by its file name and cyclic imports only work when every file is in one folder, so the hand written
# runtime, the sources of the dependencies (META-INF/ec/src of their jars) and the project are copied into one flat
# folder (a project file replaces a dependency file of the same name, like the Java class path). An import of a file that
# is not there (an optional Maven dependency of a dependency, or a name that is not a class) is removed; an import of a
# flattened member class Outer_Inner imports Outer. ecp writes the symbols of every file, then each project file is
# compiled.
# A project file fails on an ecc error, a gcc error, or an ecc warning that is a missing declaration (an undefined
# function, an undeclared class, a member that is not there, a wrong argument count).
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
# The project: one file per class name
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

# The symbols of every file (ecp does not fail on errors, ecc reports them)
for file in *.ec; do
    "$ecp" -cpp gcc -I. -c "$file" -o "../obj/${file%.ec}.sym" -symbols ../obj > /dev/null 2>&1
done

# Each project file: ecc then gcc -c
errors=0
failed_files=""
log="$object_dir/check.log"
: > "$log"
while IFS= read -r name; do
    base="${name%.ec}"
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
        gcc_output="$("$gcc" -c "${compiler_flags[@]}" -Werror=int-conversion -Werror=incompatible-pointer-types -Werror=implicit-function-declaration -Wno-pointer-sign -Wno-discarded-qualifiers "../obj/$base.c" -o "../obj/$base.o" 2>&1)"
        if [ $? -ne 0 ]; then
            serious="$(echo "$gcc_output" | grep -E 'error:' | head -20)"
            [ -z "$serious" ] && serious="$gcc_output"
        fi
        rm -f "../obj/$base.o"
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
