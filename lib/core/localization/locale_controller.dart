import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../logging/logging_providers.dart';
import '../storage/app_preferences.dart';

part 'locale_controller.g.dart';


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

    final l10n = lookupAppLocalizations(fallbackLocale);
    ref
        .read(appLoggerProvider)
        .warning(
          l10n.localeControllerUnsupportedWarning(
            storedCode,
            fallbackLocale.languageCode,
          ),
        );
    return fallbackLocale;
  }

  Future<void> update(Locale locale) async {
    state = locale;
    await ref.read(appPreferencesProvider).setLocaleCode(locale.languageCode);
  }
}
