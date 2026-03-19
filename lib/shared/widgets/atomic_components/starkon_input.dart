import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';

class StarkonInput extends StatefulWidget {
  const StarkonInput({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.height = 52,
    this.isSearch = false,
  });

  const StarkonInput.search({
    super.key,
    this.label = '',
    this.controller,
    this.hintText = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.prefixIcon = const Icon(Icons.search, size: 18),
    this.suffixIcon,
    this.height = 48,
  })  : isSearch = true,
        obscureText = false,
        keyboardType = TextInputType.text,
        textInputAction = TextInputAction.search,
        errorText = null;

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double height;
  final bool isSearch;

  @override
  State<StarkonInput> createState() => _StarkonInputState();
}

class _StarkonInputState extends State<StarkonInput> {
  late FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label.isNotEmpty && !widget.isSearch) ...[
          Text(
            widget.label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: tokens.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: spacing.s2),
        ],
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: widget.height,
          decoration: BoxDecoration(
            color: widget.isSearch ? tokens.surfaceRaised : tokens.surfaceSunken,
            borderRadius: BorderRadius.circular(widget.isSearch ? spacing.radiusFull : spacing.radiusMd),
            border: Border.all(
              color: widget.errorText != null
                  ? tokens.semanticError
                  : (_isFocused ? tokens.borderAccent : tokens.borderDefault),
              width: _isFocused ? 1.5 : 1,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: spacing.s4),
          child: Row(
            children: [
              if (widget.prefixIcon != null) ...[
                IconTheme(
                  data: IconThemeData(
                    color: tokens.textTertiary,
                    size: 20,
                  ),
                  child: widget.prefixIcon!,
                ),
                SizedBox(width: spacing.s2),
              ],
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  obscureText: widget.obscureText,
                  keyboardType: widget.keyboardType,
                  textInputAction: widget.textInputAction,
                  onChanged: widget.onChanged,
                  onSubmitted: widget.onSubmitted,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: tokens.textPrimary,
                  ),
                  cursorColor: tokens.accentPrimary,
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color: tokens.textTertiary,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              if (widget.suffixIcon != null) ...[
                SizedBox(width: spacing.s2),
                IconTheme(
                  data: IconThemeData(
                    color: tokens.textSecondary,
                    size: 20,
                  ),
                  child: widget.suffixIcon!,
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
              color: tokens.semanticError,
            ),
          ),
        ],
      ],
    );
  }
}
