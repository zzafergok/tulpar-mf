import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Explore referanslı tekil sekme bileşenidir.
///
/// Explore ve profile gibi ekranlarda üst seviye içerik segmentasyonu için
/// kullanılır. Projedeki tek tab widget yüzeyi budur; tam genişlikte sekmeler,
/// aktif durumda accent underline ve opsiyonel alt divider sunar.
enum AppTabBarVariant { underline, pill }

class AppTabBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTabBar({
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
    this.backgroundColor,
    this.showBottomDivider = true,
    this.height = 50,
    this.variant = AppTabBarVariant.underline,
  });

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Color? backgroundColor;
  final bool showBottomDivider;
  final double height;
  final AppTabBarVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return SizedBox(
      height: height,
      child: ColoredBox(
        color: backgroundColor ?? Colors.transparent,
        child: Column(
          children: [
            Expanded(
              child: Row(
                children: [
                  for (var i = 0; i < tabs.length; i++)
                    Expanded(
                      child: _AppTabBarItem(
                        label: tabs[i],
                        isSelected: i == selectedIndex,
                        variant: variant,
                        onTap: () => onSelected(i),
                      ),
                    ),
                ],
              ),
            ),
            if (showBottomDivider)
              Container(
                height: 1,
                color: colors.borderDefault.withValues(alpha: 0.45),
              )
            else
              SizedBox(height: spacing.s1),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}

class _AppTabBarItem extends StatelessWidget {
  const _AppTabBarItem({
    required this.label,
    required this.isSelected,
    required this.variant,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final AppTabBarVariant variant;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        hoverColor: Colors.transparent,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: variant == AppTabBarVariant.pill
                  ? EdgeInsets.symmetric(
                      horizontal: spacing.s4,
                      vertical: spacing.s2,
                    )
                  : EdgeInsets.zero,
              decoration: variant == AppTabBarVariant.pill
                  ? BoxDecoration(
                      color: isSelected
                          ? colors.accentPrimarySubtle
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(spacing.radiusFull),
                      border: Border.all(
                        color: isSelected
                            ? colors.borderAccent
                            : Colors.transparent,
                      ),
                    )
                  : null,
              child: Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: isSelected
                      ? (variant == AppTabBarVariant.pill
                            ? colors.accentPrimary
                            : colors.textPrimary)
                      : colors.textSecondary,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            if (isSelected && variant == AppTabBarVariant.underline)
              Container(
                margin: const EdgeInsets.only(top: 8),
                height: 3,
                width: 24,
                decoration: BoxDecoration(
                  color: colors.accentPrimary,
                  borderRadius: BorderRadius.circular(spacing.radiusFull),
                  boxShadow: [
                    BoxShadow(
                      color: colors.accentPrimary.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              )
            else
              const SizedBox(height: 11),
          ],
        ),
      ),
    );
  }
}
