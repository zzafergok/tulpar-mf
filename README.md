# Flutter Template

Production-grade, domain-agnostic Flutter template for 2025-2026.

## Stack

- Flutter `3.32.4`
- Dart `3.8.1`
- `flutter_riverpod` + code generation
- `go_router`
- `dio`
- `freezed` + `json_serializable`
- official `gen_l10n`
- `shared_preferences`
- `very_good_analysis`

## Structure

```text
lib/
  app/
  bootstrap/
  core/
  features/
    sample_items/
      data/
      domain/
      presentation/
  l10n/
```

## Commands

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter test integration_test
```

### Run by environment

```bash
flutter run -t lib/main_development.dart
flutter run -t lib/main_staging.dart
flutter run -t lib/main_production.dart
```

## What the template includes

- tiny entrypoints
- bootstrap-driven startup
- app shell with `go_router`
- feature-first clean architecture
- Dio client with interceptors and failure mapping
- local settings persistence
- light/dark themes and design tokens
- sample feature with remote datasource, cache, repository, use cases, notifier, and UI states
- unit, widget, and integration smoke tests

## How to extend

1. Copy `lib/features/sample_items` into a new feature folder.
2. Rename DTOs, entities, repository contracts, use cases, notifiers, and screens.
3. Register the feature route in `lib/app/router/app_router.dart`.
4. Add new strings to `l10n/app_en.arb` and `l10n/app_tr.arb`.
5. Run code generation again.

## Notes

- The base template stays vendor-neutral on purpose.
- `sample_items` uses demo responses through the network layer so the app works without a real backend while still exercising Dio and repository flow.
