import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Form, arama ve modal girişlerini tek bir alan bileşeni altında toplar.
///
/// Etiket, hata, leading/trailing ikon, kontrollü değer ve arama temizleme
/// davranışlarını destekler. Search, settings ve modal yüzeylerde kullanılması
/// hedeflenir.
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
    this.inputFormatters,
    this.autofillHints,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.leading,
    this.trailing,
    this.height = 52,
    this.isSearch = false,
    this.enableClearAction = false,
    this.maxLines = 1,
    this.minLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
  }) : // 4. Add an assert that maxLines >= minLines with a helpful error message.
       assert(
         maxLines >= minLines,
         'AppTextField: maxLines ($maxLines) must be greater than or equal to minLines ($minLines).',
       );

  const AppTextField.search({
    super.key,
    this.label = '',
    this.controller,
    this.value,
    this.hintText = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.inputFormatters,
    this.autofillHints,
    this.leading = const Icon(LucideIcons.search, size: 18),
    this.trailing,
    this.height = 48,
    this.enableClearAction = true,
    this.maxLines = 1,
    this.minLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.onTap,
  }) : isSearch = true,
       obscureText = false,
       keyboardType = TextInputType.text,
       textInputAction = TextInputAction.search,
       errorText = null,
       // 4. Add an assert that maxLines >= minLines with a helpful error message.
       assert(
         maxLines >= minLines,
         'AppTextField: maxLines ($maxLines) must be greater than or equal to minLines ($minLines).',
       );

  final String label;
  final TextEditingController? controller;
  final String? value;
  final String? hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;
  final Widget? leading;
  final Widget? trailing;
  final double height;
  final bool isSearch;
  final bool enableClearAction;
  final int maxLines;
  final int minLines;
  final bool enabled;
  final bool readOnly;
  final VoidCallback? onTap;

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
    // 1. Add an assert in initState restricting controller/value combinations
    assert(
      widget.controller == null || widget.value == null,
      'AppTextField: provide either controller or value, not both.',
    );

    _fallbackController = TextEditingController(text: widget.value ?? '');
    _focusNode = FocusNode()..addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Guard: controller mode should not change at runtime
    assert(
      (widget.controller == null) == (oldWidget.controller == null),
      'AppTextField: switching between controlled and uncontrolled mode '
      'is not supported. Decide at construction time.',
    );

    if (widget.controller == null && widget.value != oldWidget.value) {
      final newValue = widget.value ?? '';
      if (newValue != _fallbackController.text && !_focusNode.hasFocus) {
        _fallbackController.value = TextEditingValue(
          text: newValue,
          selection: TextSelection.collapsed(offset: newValue.length),
        );
      }
    }
  }

  void _handleFocusChange() {
    // 3. Guard the focus listener callback with a mounted check
    if (!mounted) return;
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _fallbackController.dispose();
    _focusNode
      ..removeListener(_handleFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final effectiveTrailing = _buildTrailing(colors, spacing);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label.isNotEmpty && !widget.isSearch) ...[
          Text(
            widget.label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: spacing.s2),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: widget.maxLines > 1 ? null : widget.height,
          decoration: BoxDecoration(
            color: widget.enabled
                ? (widget.isSearch
                      ? colors.surfaceRaised
                      : colors.surfaceSunken)
                : colors.surfaceRaised.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(
              widget.isSearch ? spacing.radiusFull : spacing.radiusMd,
            ),
            border: Border.all(
              color: !widget.enabled
                  ? colors.borderDefault.withValues(alpha: 0.6)
                  : widget.errorText != null
                  ? colors.semanticError
                  : _isFocused
                  ? colors.borderAccent
                  : colors.borderDefault,
              width: _isFocused ? 1.5 : 1,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: spacing.s4),
          child: Row(
            crossAxisAlignment: widget.maxLines > 1
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              if (widget.leading != null) ...[
                Padding(
                  padding: EdgeInsets.only(top: widget.maxLines > 1 ? 14 : 0),
                  child: IconTheme(
                    data: IconThemeData(color: colors.textTertiary, size: 20),
                    child: widget.leading!,
                  ),
                ),
                SizedBox(width: spacing.s2),
              ],
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  obscureText: widget.obscureText,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  inputFormatters: widget.inputFormatters,
                  autofillHints: widget.autofillHints,
                  enabled: widget.enabled,
                  readOnly: widget.readOnly,
                  onTap: widget.onTap,
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                  maxLines: widget.maxLines,
                  minLines: widget.minLines,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: widget.enabled
                        ? colors.textPrimary
                        : colors.textTertiary,
                  ),
                  cursorColor: colors.accentPrimary,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.textTertiary,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: widget.maxLines > 1 ? 14 : 0,
                    ),
                  ),
                ),
              ),
              if (effectiveTrailing != null) ...[
                SizedBox(width: spacing.s2),
                IconTheme(
                  data: IconThemeData(color: colors.textSecondary, size: 20),
                  child: effectiveTrailing,
                ),
              ],
            ],
          ),
        ),
        if (widget.errorText != null) ...[
          SizedBox(height: spacing.s1),
          Text(
            widget.errorText!,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.semanticError,
            ),
          ),
        ],
      ],
    );
  }

  Widget? _buildTrailing(AppColors colors, AppSpacingTheme spacing) {
    if (widget.trailing != null) return widget.trailing;
    if (!widget.enableClearAction || _controller.text.isEmpty) return null;

    return IconButton(
      onPressed: () {
        _controller.clear();
        widget.onChanged?.call('');
        // 5. Ensure _buildTrailing does not call setState if unmounted
        if (mounted) {
          setState(() {});
        }
      },
      icon: const Icon(LucideIcons.x),
      splashRadius: spacing.s4,
      color: colors.textSecondary,
    );
  }
}
