#!/bin/sh
# Local checks for sk098-mobile-launch-pack detection. Run: sh scripts/check.sh
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
det=skill/mobile-launch-pack/scripts/detect.sh
fail=0

expect() { # label dir expected-output expected-exit
  out=$(sh "$det" "$2" 2>&1) && code=0 || code=$?
  if [ "$out" = "$3" ] && [ "$code" -eq "$4" ]; then echo "ok: $1"
  else echo "FAIL: $1 got [$out] exit $code, want [$3] exit $4"; fail=1; fi
}

echo "== detection on fixtures"
expect android testdata/android "android" 0
expect ios testdata/ios "ios" 0
expect flutter-only testdata/flutter "flutter" 0
expect mixed-android-and-ios testdata/mixed "$(printf 'android\nios')" 0
expect none testdata/none "none" 1

echo "== usage errors"
sh "$det" >/dev/null 2>&1 && code=0 || code=$?
[ "$code" -eq 2 ] && echo "ok: missing argument exits 2" || { echo "FAIL: missing argument exit $code"; fail=1; }
sh "$det" testdata/does-not-exist >/dev/null 2>&1 && code=0 || code=$?
[ "$code" -eq 2 ] && echo "ok: missing directory exits 2" || { echo "FAIL: missing directory exit $code"; fail=1; }

echo "== determinism"
a=$(sh "$det" testdata/mixed)
b=$(sh "$det" testdata/mixed)
[ "$a" = "$b" ] && echo "ok" || { echo "FAIL: output differs"; fail=1; }

if [ "$fail" -ne 0 ]; then echo "CHECKS FAILED"; exit 1; fi
echo "ALL CHECKS PASSED"
