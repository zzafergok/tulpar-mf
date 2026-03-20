import 'dart:ui';

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/system_ui_style.dart';

/// Uygulama üst çubuğunu standart ve geniş başlık varyantlarıyla sunar.
///
/// Feed, profile, search ve detail ekranlarının tümünde ortak app bar
/// davranışını korumak için tasarlanmıştır.
class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.bottom,
    this.showBlur = true,
    this.isTransparent = false,
    this.isLargeTitle = false,
  });

  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final bool showBlur;
  final bool isTransparent;
  final bool isLargeTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;

    return ClipRect(
      child: BackdropFilter(
        filter: showBlur
            ? ImageFilter.blur(sigmaX: 20, sigmaY: 20)
            : ImageFilter.blur(),
        child: ColoredBox(
          color: isTransparent
              ? Colors.transparent
              : colors.bgOverlay.withValues(alpha: showBlur ? 0.8 : 1),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            systemOverlayStyle: starkonSystemUiOverlayStyle(theme),
            leading: leading,
            title: DefaultTextStyle.merge(
              style: (isLargeTitle
                      ? theme.textTheme.headlineSmall
                      : theme.textTheme.titleLarge)
                  ?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
              child: title ?? const SizedBox.shrink(),
            ),
            actions: actions,
            bottom: bottom,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}

class StarkonAppBar extends AppAppBar {
  const StarkonAppBar({
    super.key,
    super.title,
    super.leading,
    super.actions,
    super.bottom,
    super.showBlur,
  });
}
