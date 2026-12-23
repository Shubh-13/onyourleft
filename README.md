# onyourleft

Open-source, local-first Android app for recording runs and walks.

V1 stores every activity on the phone. Recording, storage, review, and metrics work offline after install. There is no backend, account, cloud sync, or social feed.

## Requirements

- Flutter (stable)
- Android SDK
- JDK 21, including `javac`. MapLibre needs JDK 21 for Android builds.

Android `minSdk` is 26.

## Packages

This repository is a Dart workspace. From the repository root:

```bash
flutter pub get
```

That resolves the app and the `domain`, `data`, and `recording` packages.

## Tests and analysis

From the repository root:

```bash
flutter analyze
flutter test
```

Package checks:

```bash
cd packages/data && flutter analyze && flutter test
cd packages/recording && flutter analyze && flutter test
cd packages/domain && dart analyze && dart test
```

Kotlin unit tests, from `android/`, with JDK 21 on `JAVA_HOME`:

```bash
export JAVA_HOME=/path/to/jdk-21
./gradlew :recording:testDebugUnitTest
```

## Run

```bash
export JAVA_HOME=/path/to/jdk-21
flutter run --debug
```

Installable builds start with an empty history. Sample activities are inserted only when a debug build is launched with `--dart-define=ONYLEFT_SEED=true`.

Chrome can review the same saved-activity screens:

```bash
flutter run -d chrome --debug
```

Recording stays Android-only.

## Debug APK

```bash
export JAVA_HOME=/path/to/jdk-21
flutter build apk --debug
```

The APK is written to `build/app/outputs/flutter-apk/app-debug.apk`.

GitHub Actions also builds this debug APK. Open the **Debug APK** workflow run for the branch or pull request, then download the `onyourleft-debug-apk` artifact.

## Privacy

- Activity records and GPS traces stay on the device.
- Android backup is off. `activity.db`, `activity.db-wal`, and `activity.db-shm` are excluded from cloud backup and device transfer.
- V1 has no export path.

## Docs

- [V1 requirements](docs/v1-requirements.md)
- [V1 technical design](docs/v1-technical-design.md)
- [UI reference](docs/ui-reference.md)
- [UI mockups](docs/ui-mockups/)
- [Data package](packages/data/README.md)
- [Recording package](packages/recording/README.md)
