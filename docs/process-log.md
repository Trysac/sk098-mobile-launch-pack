# Process log

2026-12-04. Built by hand, no factory run, no API spend. Windows PC without a Swift toolchain; the detection script is POSIX sh and needs no Swift.

## Decisions

- Detection is file-based and does not compile. Flutter is checked first so that its android/ and ios/ folders are not counted twice.
- The lite version does not compute a verdict; the pro pack does.

## Verification

- `sh scripts/check.sh`: detection on five fixtures, usage errors, determinism.
