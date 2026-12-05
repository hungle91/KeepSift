# SpaceSense

## Development

Design: [docs/SYSTEM_DESIGN.md](docs/SYSTEM_DESIGN.md).

```
flutter pub get
dart run tool/gen_pseudo.dart
flutter gen-l10n
dart run tool/gen_native_strings.dart
dart run pigeon --input pigeons/core_api.dart
dart format lib/data/core_api.g.dart
dart run tool/check_arb.dart
flutter analyze
flutter test
flutter run
```
