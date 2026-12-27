#!/usr/bin/env bash
# Build every shipped solution (7 problems x 5 languages: C++20, Rust, Go, Python 3, Node.js),
# compile the commemorative originals, and cross-check everything against brute force.
# Exit code 0 means every check passed.
set -uo pipefail
cd "$(dirname "$0")"
BIN="$(mktemp -d)"
export SHOWCASE_BIN="$BIN"
trap 'rm -rf "$BIN"' EXIT

fail=0
step() { printf '\n== %s\n' "$1"; }
build() { if ! "$@" >"$BIN/build.log" 2>&1; then echo "BUILD FAILED: $*"; cat "$BIN/build.log"; fail=1; fi; }

step "Toolchain versions"
g++ --version | head -1; rustc --version; go version; python3 --version; node --version

step "Build all 7 problems x 5 languages"
for p in stage-01-silent-cloister:p1:01-silent_cloister \
         stage-02-gringotts-balance:p2:02-gringotts_balance \
         stage-03-tidal-astrolabe:p3:03-tidal_astrolabe \
         stage-04-scriptorium-coffer:p4:04-scriptorium_coffer \
         stage-05-weighted-galleons:p5:05-weighted_galleons \
         stage-06-hidden-parchment:p6:06-hidden_parchment \
         stage-07-bronze-eagle:p7:07-bronze_eagle; do
  dir="${p%%:*}"; rest="${p#*:}"; tag="${rest%%:*}"; name="${rest#*:}"
  build g++ -std=c++20 -O2 -Wall -Wextra -o "$BIN/${tag}_cpp" "problems/$dir/solutions/$name.cpp"
  build rustc -O --crate-name stage_sol -o "$BIN/${tag}_rs" "problems/$dir/solutions/$name.rs"
  build go build -o "$BIN/${tag}_go" "problems/$dir/solutions/$name.go"
  python3 -m py_compile "problems/$dir/solutions/$name.py" || fail=1
  node --check "problems/$dir/solutions/$name.js" || fail=1
done
find . -name __pycache__ -type d -prune -exec rm -rf {} +

step "Compile commemorative originals (verbatim C sources)"
build gcc -O2 -x c -o "$BIN/p1_orig" problems/stage-01-silent-cloister/original/01-silent_cloister_archive.c
build gcc -O2 -x c -o "$BIN/p4_orig" problems/stage-04-scriptorium-coffer/original/04-scriptorium_coffer_archive.c

if [ "$fail" -ne 0 ]; then echo "Build step failed."; exit 1; fi
echo "All builds succeeded (7 problems x 5 languages + 2 originals)."

step "Cross-checks"
python3 tests/verify.py all
rc=$?
find . -name __pycache__ -type d -prune -exec rm -rf {} +
if [ "$rc" -eq 0 ]; then
  printf '\nALL TESTS PASSED\n'
else
  printf '\nSOME TESTS FAILED\n'
fi
exit "$rc"
