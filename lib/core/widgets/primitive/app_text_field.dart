import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_text_field_container.dart';
import 'app_text_field_decoration.dart';
import 'app_text_field_input.dart';

export 'app_text_field_container.dart';
export 'app_text_field_decoration.dart';
export 'app_text_field_input.dart';

/// Form, arama ve modal girişlerini tek bir alan bileşeni altında toplar.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.label = '',
    this.controller,
    this.value,
    this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.leading,
    this.trailing,
    this.height = 56,
    this.isSearch = false,
    this.enableClearAction = false,
    this.maxLines = 1,
    this.minLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.focusNode,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.textAlign = TextAlign.start,
    this.textStyle,
    this.hintStyle,
  }) : assert(
         maxLines >= minLines,
         'AppTextField: maxLines ($maxLines) must be >= minLines ($minLines).',
       );

  const AppTextField.search({
    super.key,
    this.label = '',
    this.controller,
    this.value,
    this.hintText = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.leading = const Icon(Icons.search, size: 18),
    this.trailing,
    this.height = 48,
    this.enableClearAction = true,
    this.maxLines = 1,
    this.minLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
    this.focusNode,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.textAlign = TextAlign.start,
    this.textStyle,
    this.hintStyle,
  }) : isSearch = true,
       obscureText = false,
       keyboardType = TextInputType.text,
       textInputAction = TextInputAction.search,
       errorText = null,
       assert(
         maxLines >= minLines,
         'AppTextField: maxLines ($maxLines) must be >= minLines ($minLines).',
       );

  final String label;
  final TextEditingController? controller;
  final String? value;
  final String? hintText;
  final String? errorText;
  final bool obscureText;
  final bool isSearch;
  final bool enableClearAction;
  final bool enabled;
  final bool readOnly;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? leading;
  final Widget? trailing;
  final double height;
  final int maxLines;
  final int minLines;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final TextAlign textAlign;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final TextEditingController _fallbackController;
  late final FocusNode _focusNode;
  bool _isFocused = false;

  TextEditingController get _controller =>
      widget.controller ?? _fallbackController;

  @override
  void initState() {
    super.initState();
    assert(
      widget.controller == null || widget.value == null,
      'AppTextField: provide either controller or value, not both.',
    );

    _fallbackController = TextEditingController(text: widget.value ?? '');
    _focusNode = widget.focusNode ?? FocusNode()
      ..addListener(_handleFocusChange);
    if (widget.focusNode != null) {
      widget.focusNode!.addListener(_handleFocusChange);
    }
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    assert(
      (widget.controller == null) == (oldWidget.controller == null),
      'AppTextField: switching between controlled and uncontrolled mode is not supported.',
    );

    if (widget.value != oldWidget.value) {
      final newValue = widget.value ?? '';
      if (newValue != _controller.text) {
        _controller.value = TextEditingValue(
          text: newValue,
          selection: TextSelection.collapsed(offset: newValue.length),
        );
      }
    }
  }

  void _handleFocusChange() {
    if (!mounted) return;
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _fallbackController.dispose();
    _focusNode.removeListener(_handleFocusChange);
    if (widget.focusNode == null) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final effectiveTrailing = buildTextFieldTrailing(
      trailing: widget.trailing,
      enableClearAction: widget.enableClearAction,
      controller: _controller,
      colors: colors,
      spacing: spacing,
      onClear: () {
        _controller.clear();
        widget.onChanged?.call('');
        if (mounted) setState(() {});
      },
    );

    return AppTextFieldContainer(
      label: widget.label,
      colors: colors,
      spacing: spacing,
      enabled: widget.enabled,
      isSearch: widget.isSearch,
      isFocused: _isFocused,
      errorText: widget.errorText,
      borderRadius: widget.borderRadius ?? spacing.radiusLg,
      height: widget.height,
      maxLines: widget.maxLines,
      leading: widget.leading,
      trailing: effectiveTrailing,
      backgroundColor: widget.backgroundColor,
      borderColor: widget.borderColor,
      child: AppTextFieldInput(
        controller: _controller,
        focusNode: _focusNode,
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        onTap: widget.onTap,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        textAlign: widget.textAlign,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        textStyle: widget.textStyle,
        hintStyle: widget.hintStyle,
        hintText: widget.hintText,
        colors: colors,
      ),
    );
  }
}
