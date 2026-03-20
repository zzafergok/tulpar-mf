import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_mode_controller.dart';
import '../../../core/widgets/index.dart';

/// Demo ekranlarının ortak iskeletini sağlar.
///
/// App bar, geri dönüş, tema toggle ve klavye dismiss davranışını tek yerde
/// toplar. Böylece tüm demo ekranları aynı shell içinde davranır.
class ExplorerDemoScaffold extends ConsumerWidget {
  const ExplorerDemoScaffold({
    required this.title,
    required this.child,
    super.key,
  });

  final String title;
  final Widget child;

  void _handleBack(BuildContext context) {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
      return;
    }

    Navigator.of(context, rootNavigator: true).maybePop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final currentMode = ref.watch(themeModeControllerProvider);
    final mediaQuery = MediaQuery.of(context);
    final bottomSafeArea = mediaQuery.padding.bottom;
    final bottomNavClearance = bottomSafeArea + 120;

    return Scaffold(
      backgroundColor: theme.colors.bgPrimary,
      appBar: AppAppBar(
        leading: IconButton(
          onPressed: () => _handleBack(context),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(title),
        actions: [
          IconButton(
            onPressed: () {
              ref
                  .read(themeModeControllerProvider.notifier)
                  .update(AppThemeWrapper.toggleMode(currentMode));
            },
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            ),
          ),
        ],
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(24, 16, 24, bottomNavClearance),
            child: child,
          ),
        ),
      ),
    );
  }
}
