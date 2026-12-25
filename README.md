# LIFLOW, stage 1

Status: not yet compiled, analyzed or tested.

## Install the tools
- Flutter (includes Dart): https://docs.flutter.dev/get-started/install
  - macOS: `brew install --cask flutter`
  - Linux: `sudo snap install flutter --classic`
- Android: install Android Studio, then run `flutter doctor --android-licenses`
- iOS (Mac only): install Xcode from the App Store, then `sudo xcodebuild -runFirstLaunch`
- Check with `flutter doctor -v`

## Run (Windows: use Git Bash)
    bash setup.sh
    flutter run

## Layout
`lib/core` theme and logic, `lib/data` Drift database, `lib/features` screens, `lib/l10n` en/fr/ar.

## Database
Schema version 1: `tasks(id, title, done, created_at)`. No migrations yet. No environment variables or keys.
