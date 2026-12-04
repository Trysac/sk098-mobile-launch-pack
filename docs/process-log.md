# Process log

## Time

2026-12-04. Built by hand in one session on a Windows PC without a Swift toolchain. Detection is POSIX sh, so no Swift is needed.

## Tokens

<!-- tokens: filled by orchestrator -->

## Errors, causes and fixes

- Scripts directory was created after the first write, so the check script failed to write. Fixed by creating the directory first.
- Lite `.gitignore` was overwritten with an empty file. Cause: a second write to the same path. Fixed by restoring it from the initial commit.
- Vendored pro folders were named with an sk-prefix, which failed the skill-name check (S003). Fixed by renaming them to the skill names.

## Decisions

- Detection is file-based. Flutter is checked first so its android/ and ios/ folders are not counted as native platforms.
- Lite does not compute a verdict; the pro pack does.
- Price is USD 29 from the header. The spec body says the bundle costs 19 while the individual skills sum to 36, so the price is flagged for Miguel.

## Verification

- `sh scripts/check.sh`: detection on five fixtures, usage errors, determinism.
