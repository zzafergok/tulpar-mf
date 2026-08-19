import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_text_field_decoration.dart';

class AppTextFieldContainer extends StatelessWidget {
  const AppTextFieldContainer({
    required this.child,
    required this.label,
    required this.colors,
    required this.spacing,
    required this.enabled,
    required this.isSearch,
    required this.isFocused,
    required this.errorText,
    required this.borderRadius,
    required this.height,
    required this.maxLines,
    required this.leading,
    required this.trailing,
    this.backgroundColor,
    this.borderColor,
    super.key,
  });

  final Widget child;
  final String label;
  final AppColors colors;
  final AppSpacingTheme spacing;
  final bool enabled;
  final bool isSearch;
  final bool isFocused;
  final String? errorText;
  final double borderRadius;
  final double height;
  final int maxLines;
  final Widget? leading;
  final Widget? trailing;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty && !isSearch) ...[
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: spacing.s2),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: BoxConstraints(minHeight: maxLines > 1 ? 0 : height),
          decoration: resolveTextFieldBoxDecoration(
            colors: colors,
            enabled: enabled,
            isSearch: isSearch,
            isFocused: isFocused,
            errorText: errorText,
            borderRadius: borderRadius,
            backgroundColor: backgroundColor,
            borderColor: borderColor,
          ),
          padding: EdgeInsets.symmetric(horizontal: spacing.s4),
          child: Row(
            crossAxisAlignment: maxLines > 1
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              if (leading != null) ...[
                Padding(
                  padding: EdgeInsets.only(top: maxLines > 1 ? 14 : 0),
                  child: IconTheme(
                    data: IconThemeData(color: colors.textTertiary, size: 20),
                    child: leading!,
                  ),
                ),
                SizedBox(width: spacing.s2),
              ],
              Expanded(child: child),
              if (trailing != null) ...[
                SizedBox(width: spacing.s2),
                IconTheme(
                  data: IconThemeData(color: colors.textSecondary, size: 20),
                  child: trailing!,
                ),
              ],
            ],
          ),
        ),
        if (errorText != null) ...[
          SizedBox(height: spacing.s1),
          Text(
            errorText!,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.semanticError,
            ),
          ),
        ],
      ],
    );
  }
}
