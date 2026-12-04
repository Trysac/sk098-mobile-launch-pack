# Usage

1. Run `sh skill/mobile-launch-pack/scripts/detect.sh <project-dir>`.
2. For each platform printed, run its review skill. Skip and report any skill that is not installed.
3. Run mobile-store-release-gate with the platform mapping in SKILL.md.
4. Read the store blockers first, then the improvements.

Exit codes: 0 platforms found, 1 none found, 2 usage or input error.
