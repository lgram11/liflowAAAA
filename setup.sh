#!/usr/bin/env bash
set -e
flutter create --project-name liflow --platforms=android,ios .
rm -f test/widget_test.dart
flutter pub add flutter_localizations --sdk=flutter
flutter pub add intl:any flutter_riverpod go_router drift drift_flutter dev:drift_dev dev:build_runner
grep -q '^  generate: true' pubspec.yaml || sed -i.bak 's/^flutter:$/flutter:\n  generate: true/' pubspec.yaml
flutter gen-l10n
dart run build_runner build
flutter analyze --no-fatal-infos
flutter test
