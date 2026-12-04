# sk098 mobile-launch-pack

Lite routing skill for mobile launches. It detects which platforms a project uses (Android, Flutter, iOS), so only the matching reviews run, and then points to the store release gate.

Lite contents: `skill/mobile-launch-pack/` (SKILL.md and the detection script), `testdata/` (inert fixtures for android, ios, flutter, mixed and none), `scripts/check.sh`, and `docs/`.

## Install

Copy `skill/mobile-launch-pack/` into your agent's skills folder. The skill expects the review skills (android-compose-review, swiftui-ios-review, flutter-app-review) and mobile-store-release-gate to be installed next to it. Missing ones are reported and skipped.

## Usage

    sh skill/mobile-launch-pack/scripts/detect.sh <project-dir>

Prints `android`, `flutter`, `ios` (one per line, fixed order) or `none`.

Checks: `sh scripts/check.sh` runs detection on every fixture and the usage errors. Swift is not involved, so this runs on any POSIX shell.

## Exit codes

- 0: at least one platform detected.
- 1: no platform detected (`none`).
- 2: usage or input error (no argument, or not a directory).

## Notes

The fixtures are inert text files. They are not real projects and contain no secrets or network references.
