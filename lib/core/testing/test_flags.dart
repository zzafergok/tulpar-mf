/// Global flags for unit and integration testing.
///
/// These flags allow individual widgets to detect if they are running within
/// a test environment in a cross-platform way (supporting web, desktop, and mobile),
/// without relying on non-web-compatible `Platform` or `dart:io` APIs.

/// Flag to indicate if the app is currently running within a test suite.
///
/// This flag must be set to `true` in the `setUpAll` block or the beginning
/// of any widget test that requires test-specific rendering behavior.
/// Defaults to `false`.
bool isRunningInTest = false;
