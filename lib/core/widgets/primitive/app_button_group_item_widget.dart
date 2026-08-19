import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'app_button_group.dart';

class ButtonGroupVisualState {
  const ButtonGroupVisualState({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final BoxBorder border;
}

class ButtonGroupItemWidget<T> extends StatefulWidget {
  const ButtonGroupItemWidget({
    required this.item,
    required this.isSelected,
    required this.groupEnabled,
    required this.layout,
    required this.height,
    required this.borderRadius,
    required this.onTap,
    super.key,
    this.joinedBorderRadius,
  });

  final AppButtonGroupItem<T> item;
  final bool isSelected;
  final bool groupEnabled;
  final AppButtonGroupLayout layout;
  final double height;
  final double borderRadius;
  final BorderRadius? joinedBorderRadius;
  final VoidCallback onTap;

  @override
  State<ButtonGroupItemWidget<T>> createState() =>
      _ButtonGroupItemWidgetState<T>();
}

class _ButtonGroupItemWidgetState<T> extends State<ButtonGroupItemWidget<T>> {
  bool _pressed = false;

  bool get _isEnabled => widget.groupEnabled && widget.item.enabled;

  void _setPressed(bool value) {
    if (!_isEnabled) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final isJoined = widget.layout == AppButtonGroupLayout.joined;
    final borderRadius =
        widget.joinedBorderRadius ?? BorderRadius.circular(widget.borderRadius);
    final visualState = _resolveVisualState(colors, isJoined);
    final content = _buildContent(theme, visualState.foreground, isJoined);

    return AnimatedScale(
      duration: const Duration(milliseconds: 80),
      curve: Curves.easeInOut,
      scale: _pressed ? 0.95 : 1,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _setPressed(true),
        onTapUp: (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: _isEnabled ? widget.onTap : null,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
          opacity: _isEnabled ? 1 : 0.55,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeInOut,
            height: widget.height,
            constraints: BoxConstraints(
              minWidth: widget.item.label == null ? widget.height : 0,
            ),
            padding: _contentPadding(),
            decoration: BoxDecoration(
              color: visualState.background,
              borderRadius: borderRadius,
              border: visualState.border,
            ),
            child: Center(child: content),
          ),
        ),
      ),
    );
  }

  EdgeInsetsGeometry _contentPadding() {
    final hasLabel = widget.item.label != null;
    final hasIcon = widget.item.icon != null;

    if (widget.layout == AppButtonGroupLayout.joined) {
      if (hasIcon && !hasLabel) {
        return const EdgeInsets.symmetric(horizontal: 11);
      }
      if (hasIcon && hasLabel) {
        return const EdgeInsets.symmetric(horizontal: 12);
      }
      return const EdgeInsets.symmetric(horizontal: 14);
    }

    if (hasIcon && !hasLabel) {
      return const EdgeInsets.symmetric(horizontal: 8);
    }
    if (hasIcon && hasLabel) {
      return const EdgeInsets.symmetric(horizontal: 12);
    }
    return const EdgeInsets.symmetric(horizontal: 14);
  }

  ButtonGroupVisualState _resolveVisualState(AppColors colors, bool isJoined) {
    if (!_isEnabled) {
      final background = isJoined
          ? colors.surfaceDefault.withValues(alpha: 0.5)
          : colors.selectionChipUnselectedBackground.withValues(alpha: 0.5);
      return ButtonGroupVisualState(
        background: background,
        foreground: colors.textTertiary,
        border: isJoined
            ? Border.all(color: Colors.transparent)
            : Border.all(
                color: colors.selectionChipUnselectedBorder.withValues(
                  alpha: 0.5,
                ),
              ),
      );
    }

    if (widget.isSelected) {
      return ButtonGroupVisualState(
        background: isJoined
            ? colors.accentPrimarySubtle
            : colors.selectionChipSelectedBackground,
        foreground: isJoined
            ? colors.accentPrimary
            : colors.selectionChipSelectedText,
        border: Border.all(
          color: isJoined
              ? colors.borderAccent
              : colors.selectionChipSelectedBorder,
          width: 1.5,
        ),
      );
    }

    return ButtonGroupVisualState(
      background: isJoined
          ? colors.surfaceDefault
          : colors.selectionChipUnselectedBackground,
      foreground: isJoined
          ? colors.textSecondary
          : colors.selectionChipUnselectedText,
      border: widget.layout == AppButtonGroupLayout.separated
          ? Border.all(color: colors.selectionChipUnselectedBorder)
          : Border.all(color: Colors.transparent),
    );
  }

  Widget _buildContent(ThemeData theme, Color foreground, bool isJoined) {
    final hasIcon = widget.item.icon != null;
    final hasLabel = widget.item.label != null;
    final showCheck =
        widget.layout == AppButtonGroupLayout.separated && widget.isSelected;

    if (hasIcon && !hasLabel && !showCheck) {
      return Icon(widget.item.icon, size: 18, color: foreground);
    }

    final textStyle = theme.textTheme.labelMedium?.copyWith(
      color: foreground,
      fontSize: 13,
      fontWeight: isJoined ? FontWeight.w600 : FontWeight.w500,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.layout == AppButtonGroupLayout.separated)
          AnimatedSize(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeInOut,
            alignment: Alignment.centerLeft,
            child: showCheck
                ? Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 150),
                      curve: Curves.easeInOut,
                      opacity: showCheck ? 1 : 0,
                      child: Icon(
                        Icons.check_rounded,
                        size: 12,
                        color: foreground,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        if (hasIcon) ...[
          Icon(widget.item.icon, size: hasLabel ? 16 : 18, color: foreground),
          if (hasLabel) const SizedBox(width: 6),
        ],
        if (hasLabel)
          Flexible(
            child: Text(
              widget.item.label!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle,
            ),
          ),
      ],
    );
  }
}
