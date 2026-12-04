#!/bin/sh
# Detects mobile platforms from project files. Usage: sh detect.sh <project-dir>
# Prints one platform per line in fixed order (android, flutter, ios), or "none".
# Exit 0 platforms found, 1 none found, 2 usage or input error. Files are read, never executed.
set -eu
root=${1:-}
[ -n "$root" ] || { echo "usage: sh detect.sh <project-dir>" >&2; exit 2; }
[ -d "$root" ] || { echo "error: not a directory: $root" >&2; exit 2; }

files=$(find "$root" -type f ! -path '*/.git/*' ! -path '*/build/*' ! -path '*/Pods/*' \
  ! -path '*/.build/*' ! -path '*/DerivedData/*' ! -path '*/node_modules/*' | LC_ALL=C sort)
dirs=$(find "$root" -type d \( -name '*.xcodeproj' -o -name '*.xcworkspace' \) ! -path '*/Pods/*' | LC_ALL=C sort)
pubspecs=$(printf '%s\n' "$files" | grep '/pubspec\.yaml$' || true)
gradles=$(printf '%s\n' "$files" | grep -E '/build\.gradle(\.kts)?$' || true)
swifts=$(printf '%s\n' "$files" | grep '\.swift$' || true)

flutter=0
for p in $pubspecs; do
  if grep -q 'sdk: flutter' "$p"; then flutter=1; fi
done

has_android=0
if printf '%s\n' "$files" | grep -q '/AndroidManifest\.xml$'; then has_android=1; fi
for g in $gradles; do
  if grep -q 'com\.android\.\(application\|library\)' "$g"; then has_android=1; fi
done

has_ios=0
if [ -n "$dirs" ]; then has_ios=1; fi
for s in $swifts; do
  if grep -q '^import SwiftUI' "$s"; then has_ios=1; fi
done

# Flutter projects keep android/ and ios/ folders; they are reviewed as flutter only.
if [ "$flutter" -eq 1 ]; then has_android=0; has_ios=0; fi

found=0
if [ "$has_android" -eq 1 ]; then echo android; found=1; fi
if [ "$flutter" -eq 1 ]; then echo flutter; found=1; fi
if [ "$has_ios" -eq 1 ]; then echo ios; found=1; fi
if [ "$found" -eq 0 ]; then echo none; exit 1; fi
exit 0
