---
name: mobile-launch-pack
description: "Routes mobile app work: reviews Compose, SwiftUI or Flutter code, then runs a store release gate for privacy, permissions and metadata. Use before submitting to App Store or Google Play."
metadata:
  version: "1.0.0"
---

# Mobile launch routing (lite)

Use this skill when a mobile app is about to be reviewed or submitted. It routes the work to the right platform review and then to the store gate. It does not replace those skills.

## When NOT to use

- Web releases: use a11y-i18n-pack or web-perf-budget-review.
- Only the store gate: use mobile-store-release-gate directly.
- Only a code review of one platform: use android-compose-review, swiftui-ios-review or flutter-app-review.
- Submitting the build: the pack reviews and gates; it never contacts the stores.
- Mobile backend services: use the backend review skill for that stack.

## Steps

1. Detect platforms: `sh scripts/detect.sh <project-dir>`. It prints `android`, `flutter`, `ios`, or `none`, one per line.
2. For each detected platform, run only that platform's review: `android` uses android-compose-review, `ios` uses swiftui-ios-review, `flutter` uses flutter-app-review. If a skill is not installed, say so and skip it. Never invoke a skill for a platform that was not detected.
3. Run mobile-store-release-gate on the project. Map the platform: `android` to `--platform android`, `ios` to `--platform ios`, `flutter` to `--platform both`, and android plus ios to `--platform both`.
4. From the manifests and code, list the permissions, SDKs and data collected. Pass that list to the gate.
5. Report store blockers separately from non-blocking improvements, then give a submission checklist.

## Limits

- Detection reads file names and a few text markers. It does not compile, run, or open the network.
- The lite version does not give a consolidated verdict. The pro pack does.
