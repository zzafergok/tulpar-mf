import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_button_group_item.dart';

/// Tek seçim, çoklu seçim, yapışık veya ayrık düzen gibi tüm kombinasyonları
/// destekleyen evrensel buton grubu widget'ıdır.
///
/// Segmented control, toggle button group ve chip-style seçim yüzeylerini
/// tek bir API altında toplar. State içeride tutulmaz; seçim tamamen dışarıdan
/// kontrollü biçimde yönetilir.
enum AppButtonGroupSelectionMode { single, multiple }

enum AppButtonGroupLayout { joined, separated }

/// Bir elemana dokunulduğunda yeni seçim setini hesaplar.
///
/// Render mantığından bağımsız tutulur ki widget testine ihtiyaç duymadan
/// doğrudan birim testi yazılabilsin.
Set<T> computeAppButtonGroupSelection<T>({
  required Set<T> selectedValues,
  required T tappedValue,
  required AppButtonGroupSelectionMode selectionMode,
}) {
  if (selectionMode == AppButtonGroupSelectionMode.single) {
    if (selectedValues.contains(tappedValue)) {
      return selectedValues;
    }
    return {tappedValue};
  }

  final newSelection = Set<T>.from(selectedValues);
  if (newSelection.contains(tappedValue)) {
    newSelection.remove(tappedValue);
  } else {
    newSelection.add(tappedValue);
  }
  return newSelection;
}

class AppButtonGroup<T> extends StatelessWidget {
  const AppButtonGroup({
    required this.items,
    required this.selectedValues,
    required this.onSelectionChanged,
    super.key,
    this.selectionMode = AppButtonGroupSelectionMode.single,
    this.layout = AppButtonGroupLayout.joined,
    this.enabled = true,
    this.height,
    this.borderRadius,
  }) : assert(items.length >= 2, 'AppButtonGroup requires at least 2 items.');

  final List<AppButtonGroupItem<T>> items;
  final Set<T> selectedValues;
  final ValueChanged<Set<T>> onSelectionChanged;
  final AppButtonGroupSelectionMode selectionMode;
  final AppButtonGroupLayout layout;
  final bool enabled;
  final double? height;
  final double? borderRadius;

  Set<T> _computeNewSelection(T tappedValue) {
    return computeAppButtonGroupSelection<T>(
      selectedValues: selectedValues,
      tappedValue: tappedValue,
      selectionMode: selectionMode,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    final resolvedRadius =
        borderRadius ??
        (layout == AppButtonGroupLayout.joined ? 10.0 : spacing.radiusFull);
    final resolvedHeight =
        height ?? (layout == AppButtonGroupLayout.joined ? 40.0 : 34.0);

    if (layout == AppButtonGroupLayout.joined) {
      return _JoinedButtonGroup<T>(
        items: items,
        selectedValues: selectedValues,
        enabled: enabled,
        height: resolvedHeight,
        radius: resolvedRadius,
        onItemTap: (value) => onSelectionChanged(_computeNewSelection(value)),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final item in items)
          _ButtonGroupItemWidget<T>(
            item: item,
            isSelected: selectedValues.contains(item.value),
            groupEnabled: enabled,
            layout: layout,
            height: resolvedHeight,
            borderRadius: resolvedRadius,
            onTap: () => onSelectionChanged(_computeNewSelection(item.value)),
          ),
      ],
    );
  }
}

class _JoinedButtonGroup<T> extends StatelessWidget {
  const _JoinedButtonGroup({
    required this.items,
    required this.selectedValues,
    required this.enabled,
    required this.height,
    required this.radius,
    required this.onItemTap,
  });

  final List<AppButtonGroupItem<T>> items;
  final Set<T> selectedValues;
  final bool enabled;
  final double height;
  final double radius;
  final ValueChanged<T> onItemTap;

  BorderRadius _borderRadiusForIndex(int index, int total, double radius) {
    if (total == 1) {
      return BorderRadius.circular(radius);
    }

    if (index == 0) {
      return BorderRadius.only(
        topLeft: Radius.circular(radius),
        bottomLeft: Radius.circular(radius),
      );
    }

    if (index == total - 1) {
      return BorderRadius.only(
        topRight: Radius.circular(radius),
        bottomRight: Radius.circular(radius),
      );
    }

    return BorderRadius.zero;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: colors.surfaceDefault,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: colors.borderDefault),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var index = 0; index < items.length; index++) ...[
            Expanded(
              child: _ButtonGroupItemWidget<T>(
                item: items[index],
                isSelected: selectedValues.contains(items[index].value),
                groupEnabled: enabled,
                layout: AppButtonGroupLayout.joined,
                height: height,
                borderRadius: radius,
                joinedBorderRadius: _borderRadiusForIndex(
                  index,
                  items.length,
                  radius,
                ),
                onTap: () => onItemTap(items[index].value),
              ),
            ),
            if (index != items.length - 1)
              _JoinedDivider(
                visible:
                    !selectedValues.contains(items[index].value) &&
                    !selectedValues.contains(items[index + 1].value),
              ),
          ],
        ],
      ),
    );
  }
}

class _JoinedDivider extends StatelessWidget {
  const _JoinedDivider({required this.visible});

  final bool visible;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colors;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeInOut,
      opacity: visible ? 1 : 0,
      child: Container(width: 1, color: colors.borderDefault),
    );
  }
}

class _ButtonGroupItemWidget<T> extends StatefulWidget {
  const _ButtonGroupItemWidget({
    required this.item,
    required this.isSelected,
    required this.groupEnabled,
    required this.layout,
    required this.height,
    required this.borderRadius,
    required this.onTap,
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
  State<_ButtonGroupItemWidget<T>> createState() =>
      _ButtonGroupItemWidgetState<T>();
}

class _ButtonGroupItemWidgetState<T> extends State<_ButtonGroupItemWidget<T>> {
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

  _ButtonGroupVisualState _resolveVisualState(AppColors colors, bool isJoined) {
    if (!_isEnabled) {
      final background = isJoined
          ? colors.surfaceDefault.withValues(alpha: 0.5)
          : colors.selectionChipUnselectedBackground.withValues(alpha: 0.5);
      return _ButtonGroupVisualState(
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
      return _ButtonGroupVisualState(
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

    return _ButtonGroupVisualState(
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

    final textStyle =
        (isJoined ? theme.textTheme.labelMedium : theme.textTheme.labelMedium)
            ?.copyWith(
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
                        LucideIcons.check,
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

class _ButtonGroupVisualState {
  const _ButtonGroupVisualState({
    required this.background,
    required this.foreground,
    required this.border,
  });

  final Color background;
  final Color foreground;
  final BoxBorder border;
}
