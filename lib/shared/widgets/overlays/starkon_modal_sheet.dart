import 'package:flutter/material.dart';

import '../../../core/theme/design_tokens.dart';
import '../modals/selection_modal.dart';
import '../atomic_components/starkon_button.dart';

class StarkonModalSheet extends StatelessWidget {
  const StarkonModalSheet({
    required this.title,
    required this.child,
    this.primaryActionLabel,
    this.onPrimaryAction,
    super.key,
  });

  final String title;
  final Widget child;
  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Widget child,
    String? primaryActionLabel,
    VoidCallback? onPrimaryAction,
  }) {
    return showCustom<T>(
      context: context,
      builder: (_) => StarkonModalSheet(
        title: title,
        primaryActionLabel: primaryActionLabel,
        onPrimaryAction: onPrimaryAction,
        child: child,
      ),
    );
  }

  static Future<T?> showCustom<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    Color? barrierColor,
  }) {
    final tokens = Theme.of(context).tokens;

    // Ortak custom modal route'unu burada merkezileştiriyoruz; boylece
    // ekranlar sistem bottom sheet yerine her zaman ayni overlay katmanini
    // kullanip bottom navigation alanini da tamamen ortebiliyor.
    return ThemeAwareBottomSheet.showCustom<T>(
      context,
      barrierTint: barrierColor ?? tokens.bgScrim,
      builder: builder,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(spacing.radiusXl)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 32,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle
          SizedBox(height: spacing.s3),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: tokens.surfaceRaised,
              borderRadius: BorderRadius.circular(spacing.radiusFull),
            ),
          ),
          
          // Header
          Padding(
            padding: EdgeInsets.all(spacing.s6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close, color: tokens.textSecondary),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          
          // Content
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.6,
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              child: child,
            ),
          ),
          
          // Footer
          if (primaryActionLabel != null)
            Padding(
              padding: EdgeInsets.fromLTRB(
                spacing.s6,
                spacing.s6,
                spacing.s6,
                MediaQuery.of(context).padding.bottom + spacing.s6,
              ),
              child: StarkonButton.primary(
                onPressed: onPrimaryAction,
                isFullWidth: true,
                child: Text(primaryActionLabel!),
              ),
            )
          else
            SizedBox(height: MediaQuery.of(context).padding.bottom + spacing.s6),
        ],
      ),
    );
  }
}
