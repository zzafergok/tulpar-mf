import 'package:flutter/material.dart';

import '../../services/bottom_sheet_service.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../primitive/app_button.dart';

/// Seçilebilir liste satırlarında kullanılacak ortak option modelidir.
class SelectionOption<T> {
  const SelectionOption({required this.label, required this.value, this.icon});

  final String label;
  final T value;
  final IconData? icon;
}

/// Overlay tabanlı bottom sheet davranışını tek noktada sunar.
///
/// Ayar seçimleri, filtre panelleri ve task oluşturma modalları bu bileşen
/// üzerinden açılır. Navigasyon çubuğunu da scrim içinde bırakacak şekilde
/// tasarlanmıştır.
class AppBottomSheet<T> extends StatelessWidget {
  const AppBottomSheet
  ({
    required this.title,
    required this.options,
    required this.currentSelection,
    required this.onSelected,
    super.key,
  });

  final String title;
  final List<SelectionOption<T>> options;
  final T currentSelection;
  final ValueChanged<T> onSelected;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<SelectionOption<T>> options,
    required T currentSelection,
  }) {
    return _showRoute<T>(
      context,
      title: title,
      options: options,
      currentSelection: currentSelection,
    );
  }

  static Future<T?> showCustom<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool useRootNavigator = false,
    Color? barrierTint,
    bool showHeader = true,
    String? title,
    EdgeInsetsGeometry? contentPadding,
    double maxHeightFactor = 0.6,
  }) {
    final theme = Theme.of(context);
    return BottomSheetService.instance.show<T>(
      context: context,
      initialHeightFraction: 0,
      maxHeightFraction: maxHeightFactor,
      builder: (routeContext) {
        return Theme(
          data: theme,
          child: _AppBottomSheetShell(
            title: title,
            showHeader: showHeader,
            contentPadding: contentPadding,
            maxHeightFactor: maxHeightFactor,
            child: builder(routeContext),
          ),
        );
      },
    );
  }

  static Future<T?> _showRoute<T>(
    BuildContext context, {
    required String title,
    required List<SelectionOption<T>> options,
    required T currentSelection,
  }) {
    return showCustom<T>(
      context,
      title: title,
      builder: (sheetContext) {
        return AppBottomSheet<T>(
          title: title,
          options: options,
          currentSelection: currentSelection,
          onSelected: (value) => Navigator.of(sheetContext).pop(value),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < options.length; index++) ...[
          _AppBottomSheetOption<T>(
            option: options[index],
            isSelected: options[index].value == currentSelection,
            onTap: () => onSelected(options[index].value),
          ),
          if (index != options.length - 1) SizedBox(height: spacing.s3),
        ],
      ],
    );
  }
}

class _AppBottomSheetShell extends StatelessWidget {
  const _AppBottomSheetShell({
    required this.child,
    required this.showHeader,
    required this.maxHeightFactor,
    this.title,
    this.contentPadding,
  });

  final Widget child;
  final bool showHeader;
  final double maxHeightFactor;
  final String? title;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final mediaQuery = MediaQuery.of(context);
    final bottomInset = mediaQuery.padding.bottom;
    final contentBottomPadding = bottomInset > 0 ? bottomInset : spacing.s4;
    final handleColor = theme.brightness == Brightness.dark
        ? colors.textInverse.withValues(alpha: 0.20)
        : colors.textPrimary.withValues(alpha: 0.15);

    return Material(
      key: const Key('theme-aware-bottom-sheet-shell'),
      color: colors.bgSecondary,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: mediaQuery.size.width,
        child: SafeArea(
          top: false,
          bottom: false,
          child: Padding(
            padding: EdgeInsets.only(bottom: bottomInset),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 36,
                          height: 4,
                          decoration: BoxDecoration(
                            color: handleColor,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                      ),
                      if (showHeader) ...[
                        SizedBox(height: spacing.s3),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                title ?? '',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: colors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2,
                                ),
                              ),
                            ),
                            SizedBox(width: spacing.s3),
                            SizedBox(
                              width: 32,
                              height: 32,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: colors.surfaceRaised,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  splashRadius: 16,
                                  onPressed: () =>
                                      Navigator.of(context).maybePop(),
                                  icon: Icon(
                                    Icons.close,
                                    size: 18,
                                    color: colors.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                Flexible(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: mediaQuery.size.height * maxHeightFactor,
                    ),
                    child: SingleChildScrollView(
                      padding: contentPadding ??
                          EdgeInsets.fromLTRB(
                            spacing.s5,
                            showHeader ? spacing.s2 + 2 : spacing.s4,
                            spacing.s5,
                            contentBottomPadding,
                          ),
                      child: child,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AppBottomSheetOption<T> extends StatelessWidget {
  const _AppBottomSheetOption({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final SelectionOption<T> option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final borderRadius = BorderRadius.circular(14);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeOut,
      transitionBuilder: (child, animation) {
        return FadeTransition(opacity: animation, child: child);
      },
      child: Material(
        key: ValueKey<String>('${option.label}-$isSelected'),
        color: Colors.transparent,
        child: InkWell(
          borderRadius: borderRadius,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            height: 52,
            padding: const EdgeInsets.only(left: 12, right: 16),
            decoration: BoxDecoration(
              color: isSelected
                  ? colors.taskFilterChipSelectedBackground
                  : colors.taskFilterChipUnselectedBackground,
              borderRadius: borderRadius,
              border: Border.all(
                color: isSelected
                    ? colors.taskFilterChipSelectedBorder
                    : colors.taskFilterChipUnselectedBorder,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                if (option.icon != null) ...[
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? colors.accentPrimarySubtle
                          : colors.surfaceRaised,
                      borderRadius: BorderRadius.circular(spacing.radiusMd - 2),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      option.icon,
                      color: isSelected
                          ? colors.accentPrimary
                          : colors.textSecondary,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: Text(
                    option.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isSelected
                          ? colors.taskFilterChipSelectedText
                          : colors.taskFilterChipUnselectedText,
                      fontWeight: FontWeight.w500,
                      height: 1.2,
                    ),
                  ),
                ),
                SizedBox(
                  width: 16,
                  height: 16,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 120),
                    opacity: isSelected ? 1 : 0,
                    child: Icon(
                      Icons.check,
                      size: 16,
                      color: colors.accentPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ThemeAwareBottomSheet<T> extends AppBottomSheet<T> {
  const ThemeAwareBottomSheet
  ({
    required super.title,
    required super.options,
    required super.currentSelection,
    required super.onSelected,
    super.key,
  });

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<SelectionOption<T>> options,
    required T currentSelection,
  }) {
    return AppBottomSheet.show<T>(
      context,
      title: title,
      options: options,
      currentSelection: currentSelection,
    );
  }

  static Future<T?> showCustom<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool useRootNavigator = false,
    Color? barrierTint,
    bool showHeader = true,
    String? title,
    EdgeInsetsGeometry? contentPadding,
    double maxHeightFactor = 0.6,
  }) {
    return AppBottomSheet.showCustom<T>(
      context,
      builder: builder,
      useRootNavigator: useRootNavigator,
      barrierTint: barrierTint,
      showHeader: showHeader,
      title: title,
      contentPadding: contentPadding,
      maxHeightFactor: maxHeightFactor,
    );
  }
}

/// Başlık, içerik ve opsiyonel CTA ile genel amaçlı modal yüzeyi sunar.
///
/// Form tabanlı modal akışlarda seçim sheet'inin üzerine ek bir kolay API sağlar.
class AppModalSheet extends StatelessWidget {
  const AppModalSheet({
    required this.title,
    required this.child,
    super.key,
    this.primaryActionLabel,
    this.onPrimaryAction,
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
    return AppBottomSheet.showCustom<T>(
      context,
      title: title,
      builder: (_) => AppModalSheet(
        title: title,
        primaryActionLabel: primaryActionLabel,
        onPrimaryAction: onPrimaryAction,
        child: child,
      ),
      maxHeightFactor: 0.72,
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        child,
        if (primaryActionLabel != null) ...[
          SizedBox(height: spacing.s6),
          AppButton.primary(
            onPressed: onPrimaryAction,
            isFullWidth: true,
            child: Text(primaryActionLabel!),
          ),
        ],
      ],
    );
  }
}

class StarkonModalSheet extends AppModalSheet {
  const StarkonModalSheet({
    required super.title,
    required super.child,
    super.key,
    super.primaryActionLabel,
    super.onPrimaryAction,
  });

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required Widget child,
    String? primaryActionLabel,
    VoidCallback? onPrimaryAction,
  }) {
    return AppModalSheet.show<T>(
      context: context,
      title: title,
      child: child,
      primaryActionLabel: primaryActionLabel,
      onPrimaryAction: onPrimaryAction,
    );
  }
}
