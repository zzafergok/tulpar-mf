import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class AppTextFieldInput extends StatelessWidget {
  const AppTextFieldInput({
    required this.controller,
    required this.focusNode,
    required this.obscureText,
    required this.keyboardType,
    required this.textInputAction,
    required this.enabled,
    required this.readOnly,
    required this.onTap,
    required this.onChanged,
    required this.onSubmitted,
    required this.textAlign,
    required this.maxLines,
    required this.minLines,
    required this.textStyle,
    required this.hintStyle,
    required this.hintText,
    required this.colors,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextAlign textAlign;
  final int maxLines;
  final int minLines;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final String? hintText;
  final AppColors colors;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      enabled: enabled,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textAlign: textAlign,
      maxLines: maxLines,
      minLines: minLines,
      style: (textStyle ?? theme.textTheme.bodyMedium)?.copyWith(
        color: enabled ? colors.textPrimary : colors.textTertiary,
      ),
      cursorColor: colors.accentPrimary,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: (hintStyle ?? textStyle ?? theme.textTheme.bodyMedium)
            ?.copyWith(color: colors.textSecondary.withValues(alpha: 0.82)),
        filled: false,
        fillColor: Colors.transparent,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(vertical: maxLines > 1 ? 14 : 16),
      ),
    );
  }
}
