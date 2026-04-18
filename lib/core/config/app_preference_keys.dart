abstract final class AppPreferenceKeys {
  static const localeCode = 'app.localeCode';
  static const themeMode = 'app.themeMode';
  static const accessToken = 'app.accessToken';
  static const refreshToken = 'app.refreshToken';
  static const onboardingCompleted = 'app.onboardingCompleted';
  static const notificationsEnabled = 'app.notificationsEnabled';

  static const all = <String>{
    localeCode,
    themeMode,
    accessToken,
    refreshToken,
    onboardingCompleted,
    notificationsEnabled,
  };
}
