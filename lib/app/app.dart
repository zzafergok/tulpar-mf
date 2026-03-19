import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../core/localization/locale_controller.dart';
import '../core/theme/starkon_theme.dart';
import '../core/theme/theme_mode_controller.dart';
import 'router/app_router.dart';

class FlutterTemplateApp extends ConsumerWidget {
  const FlutterTemplateApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);
    final locale = ref.watch(localeControllerProvider);
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      theme: StarkonTheme.light(),
      darkTheme: StarkonTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocaleSupport.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );
  }
}
