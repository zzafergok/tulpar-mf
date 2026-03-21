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

> [!WARNING]
> **Do not use `lib/main.dart` directly.** This file is a placeholder that throws an error.
> To ensure the correct flavor configuration (API URLs, keys, etc.) is applied, you **MUST** specify a target using the `-t` flag.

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

## Naming Conventions (Riverpod 3.x)

To maintain consistency, follow these naming standards:

| Layer | Provider Name | Example |
| :--- | :--- | :--- |
| **Data Source** | `featureNameRemoteDataSourceProvider` | `productsRemoteDataSourceProvider` |
| **Repository** | `featureNameRepositoryProvider` | `productsRepositoryProvider` |
| **Use Case** | `actionNameUseCaseProvider` | `getProductsUseCaseProvider` |
| **Controller** | `featureNameControllerProvider` | `productsControllerProvider` (generated) |
| **View State** | `featureNameViewStateProvider` | `productsViewStateProvider` |

## Testing Patterns

The template encourages the use of **Fakes** over complex Mocks for more reliable and readable tests.

Available Fakes in `test/test_helpers/fakes.dart`:

- `FakeSampleItemsRepository`: In-memory repository for the reference implementation.
- `FakeSampleItemsRemoteDataSource`: Simulates network responses/errors.
- `FakeAppPreferences`: In-memory persistence for theme and locale testing.

Usage example:

```dart
final container = ProviderContainer(
  overrides: [
    sampleItemsRepositoryProvider.overrideWithValue(FakeSampleItemsRepository(Result.success(items))),
  ],
);
```

## Notes

- The base template stays vendor-neutral on purpose.
- `sample_items` uses demo responses through the network layer so the app works without a real backend while still exercising Dio and repository flow.

## Before You Ship

Before deploying your application to production, ensure you have completed the following critical customization steps. For a comprehensive guide, see [docs/release-checklist.md](file:///Users/zafergok/Documents/github/AKIN/flutter-template/docs/release-checklist.md).

1. **Application ID**: Update `applicationId` in `android/app/build.gradle.kts` and bundle identifier in Xcode.
2. **Signing**: Configure production signing keys for Android (key.properties) and iOS (provisioning profiles).
3. **App Name**: Set your real application name in `android/app/src/main/AndroidManifest.xml` (via strings.xml), `ios/Runner/Info.plist`, and `web/manifest.json`.
4. **Sentry DSN**: Pass your project's DSN as a build flag: `--dart-define=SENTRY_DSN=your_dsn_here`. See [docs/release-checklist.md](file:///Users/zafergok/Documents/github/AKIN/flutter-template/docs/release-checklist.md) for CI/CD setup.
5. **API Base URL**: Update the API base URLs in `lib/core/config/app_config.dart` or environment-specific files to point to your production backend.
