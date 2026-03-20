import 'dart:ui' show clampDouble;

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_button.dart';

/// Karar gerektiren akışlar için merkezde açılan modal overlay bileşenidir.
///
/// Silme onayı, kritik tercihler ve kullanıcıdan net bir karar bekleyen
/// akışlarda kullanılır. Bottom sheet'ten farklı olarak ekranın merkezinde
/// görünür ve kullanıcının devam etmeden seçim yapmasını ister.
class AppModalAction {
  const AppModalAction({
    required this.label,
    required this.onTap,
    this.isDestructive = false,
    this.isPrimary = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isDestructive;
  final bool isPrimary;
}

class AppModal extends StatelessWidget {
  const AppModal({
    required this.title,
    required this.content,
    required this.actions,
    super.key,
    this.barrierDismissible = true,
    this.icon,
  });

  final String title;
  final Widget content;
  final List<AppModalAction> actions;
  final bool barrierDismissible;
  final Widget? icon;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget content,
    required List<AppModalAction> actions,
    bool barrierDismissible = true,
    Widget? icon,
  }) {
    final colors = Theme.of(context).colors;

    return Navigator.of(context, rootNavigator: true).push<T>(
      _AppModalRoute<T>(
        barrierDismissible: barrierDismissible,
        barrierTint: colors.bgScrim.withValues(alpha: 0.65),
        builder: (routeContext) => AppModal(
          title: title,
          content: content,
          actions: actions,
          barrierDismissible: barrierDismissible,
          icon: icon,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final width = (MediaQuery.sizeOf(context).width - spacing.s6 * 2).clamp(
      0,
      340,
    );

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: width.toDouble(),
          padding: EdgeInsets.all(spacing.s6),
          decoration: BoxDecoration(
            color: colors.surfaceRaised,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(color: colors.borderDefault),
            boxShadow: [
              BoxShadow(
                color: colors.shadow.withValues(alpha: 0.26),
                blurRadius: 28,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                icon!,
                SizedBox(height: spacing.s4),
              ],
              Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: spacing.s3),
              DefaultTextStyle.merge(
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.textSecondary,
                ),
                textAlign: TextAlign.center,
                child: content,
              ),
              SizedBox(height: spacing.s6),
              if (actions.length == 2)
                Row(
                  children: [
                    for (var i = 0; i < actions.length; i++) ...[
                      Expanded(child: _AppModalActionButton(action: actions[i])),
                      if (i == 0) SizedBox(width: spacing.s3),
                    ],
                  ],
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < actions.length; i++) ...[
                      _AppModalActionButton(action: actions[i]),
                      if (i != actions.length - 1) SizedBox(height: spacing.s3),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppModalActionButton extends StatelessWidget {
  const _AppModalActionButton({required this.action});

  final AppModalAction action;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    if (action.isPrimary) {
      return AppButton.primary(
        isFullWidth: true,
        onPressed: action.onTap,
        child: Text(action.label),
      );
    }

    if (action.isDestructive) {
      return _AppModalTextAction(
        label: action.label,
        color: colors.semanticError,
        onTap: action.onTap,
      );
    }

    return AppButton.secondary(
      isFullWidth: true,
      onPressed: action.onTap,
      child: Text(action.label),
    );
  }
}

class _AppModalTextAction extends StatelessWidget {
  const _AppModalTextAction({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return SizedBox(
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: spacing.s4),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppModalRoute<T> extends PopupRoute<T> {
  _AppModalRoute({
    required this.builder,
    required this.barrierDismissible,
    required this.barrierTint,
  });

  final WidgetBuilder builder;
  @override
  final bool barrierDismissible;
  final Color barrierTint;

  static final SpringSimulation _simulation = SpringSimulation(
    const SpringDescription(mass: 1, stiffness: 340, damping: 24),
    0,
    1,
    0,
  );

  @override
  Duration get transitionDuration => const Duration(milliseconds: 280);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 180);

  @override
  Color get barrierColor => barrierTint;

  @override
  String? get barrierLabel => 'Dismiss';

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    return builder(context);
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curvedAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeIn,
    );
    final springScale = Tween<double>(begin: 0.88, end: 1).animate(
      CurvedAnimation(
        parent: animation,
        curve: _AppModalSpringCurve(_simulation),
      ),
    );

    return FadeTransition(
      opacity: curvedAnimation,
      child: ScaleTransition(
        scale: springScale,
        child: child,
      ),
    );
  }
}

class _AppModalSpringCurve extends Curve {
  const _AppModalSpringCurve(this.simulation);

  final SpringSimulation simulation;

  @override
  double transformInternal(double t) {
    return clampDouble(simulation.x(t * 0.3), 0, 1);
  }
}
