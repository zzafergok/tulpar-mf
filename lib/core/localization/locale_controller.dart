import 'dart:ui';

import 'package:riverpod_annotation/riverpod_annotation.dart';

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
    final locale = AppLocaleSupport.supportedLocales.firstWhere(
      (candidate) => candidate.languageCode == storedCode,
      orElse: AppLocaleSupport.fallback,
    );
    return locale;
  }

  Future<void> update(Locale locale) async {
    state = locale;
    await ref.read(appPreferencesProvider).setLocaleCode(locale.languageCode);
  }
}
