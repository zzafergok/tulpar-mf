import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../logging/logging_providers.dart';
import '../storage/app_preferences.dart';

part 'locale_controller.g.dart';

const _unsupportedLocaleWarningTemplate =
    'Unsupported locale code "{code}" found in preferences. Falling back to "{fallback}".';

class AppLocaleSupport {
  static const supportedLocales = [Locale('en'), Locale('tr')];

  static Locale fallback() => supportedLocales.first;
}

@riverpod
class LocaleController extends _$LocaleController {
  @override
  Locale build() {
    final storedCode = ref.read(appPreferencesProvider).localeCode;
    final fallbackLocale = AppLocaleSupport.fallback();

    if (storedCode == null || storedCode.isEmpty) {
      return fallbackLocale;
    }

    for (final locale in AppLocaleSupport.supportedLocales) {
      if (locale.languageCode == storedCode) {
        return locale;
      }
    }

    ref
        .read(appLoggerProvider)
        .warning(
          _unsupportedLocaleWarningTemplate
              .replaceFirst('{code}', storedCode)
              .replaceFirst('{fallback}', fallbackLocale.languageCode),
        );
    return fallbackLocale;
  }

  Future<void> update(Locale locale) async {
    state = locale;
    await ref.read(appPreferencesProvider).setLocaleCode(locale.languageCode);
  }
}
