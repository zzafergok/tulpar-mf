# Release Checklist

Complete the following before publishing to any app store.

## Android

- [ ] Update `applicationId` in `android/app/build.gradle.kts`
- [ ] Replace debug signing config with a release keystore
- [ ] Update `android:label` in `android/app/src/main/AndroidManifest.xml`

## iOS

- [ ] Update `CFBundleDisplayName` and `CFBundleName` in `ios/Runner/Info.plist`
- [ ] Set correct bundle identifier in Xcode project settings
- [ ] Configure signing certificate and provisioning profile

## macOS

- [ ] Update `PRODUCT_NAME` and `PRODUCT_BUNDLE_IDENTIFIER` in `macos/Runner/Configs/AppInfo.xcconfig`

## Linux

- [ ] Update `BINARY_NAME` and `APPLICATION_ID` in `linux/CMakeLists.txt`

## Web

- [ ] Update `name`, `short_name`, and `description` in `web/manifest.json`
- [ ] Update `<title>` in `web/index.html`

## General

- [ ] Set correct version and build number in `pubspec.yaml`
- [ ] Replace all placeholder assets (icons, splash screens)
- [ ] Verify `AppConfig.forFlavor(Flavor.production)` points to the correct API base URL

### Sentry Configuration

Sentry is initialized using a DSN passed at build time via `--dart-define`.

- **Build Command**: Inject the DSN using the following flag for all production builds:
  `--dart-define=SENTRY_DSN=your_dsn_here`
- **Development**: The DSN is intentionally blank for the `development` flavor. Local runs typically do not require Sentry.
- **CI/CD Injection**:
  - **GitHub Actions**: Pass as an argument from secrets: `flutter build ... --dart-define=SENTRY_DSN=${{ secrets.SENTRY_DSN }}`
  - **Fastlane**: Access via environment variables: `sh "flutter build ... --dart-define=SENTRY_DSN=#{ENV['SENTRY_DSN']}"`
- **Security**: **NEVER** commit the Sentry DSN to source control. Always inject it via environment secrets during the build process.
