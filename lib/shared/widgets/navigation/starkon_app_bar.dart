import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';

class StarkonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const StarkonAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.bottom,
    this.showBlur = true,
  });

  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;
  final PreferredSizeWidget? bottom;
  final bool showBlur;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    return ClipRect(
      child: BackdropFilter(
        filter: showBlur ? ImageFilter.blur(sigmaX: 20, sigmaY: 20) : ImageFilter.blur(sigmaX: 0, sigmaY: 0),
        child: Container(
          color: tokens.bgOverlay.withValues(alpha: showBlur ? 0.8 : 1.0),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            leading: leading,
            title: title,
            actions: actions,
            bottom: bottom,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));
}
