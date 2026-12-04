# Detection rules

- D01 Flutter: a `pubspec.yaml` contains `sdk: flutter`. Flutter wins: its `android/` and `ios/` folders are not reported separately.
- D02 Android: an `AndroidManifest.xml` exists, or a `build.gradle` or `build.gradle.kts` contains `com.android.application` or `com.android.library`. Not applied to Flutter projects.
- D03 iOS: an `.xcodeproj` or `.xcworkspace` folder exists, or a `.swift` file starts with `import SwiftUI`. Not applied to Flutter projects.
- D04 Ignored folders: `.git`, `build`, `Pods`, `.build`, `DerivedData`, `node_modules`.
