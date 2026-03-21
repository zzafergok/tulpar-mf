import 'package:flutter/material.dart';
import '../../../../../core/theme/design_tokens.dart';

class TaskFeedFilterChip extends StatelessWidget {
  const TaskFeedFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.showCheckIcon = false,
    super.key,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showCheckIcon;

  static const _taskChipRadius = 100.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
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
        borderRadius: BorderRadius.circular(_taskChipRadius),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeInOut,
          height: 34,
          padding: EdgeInsets.symmetric(horizontal: spacing.s4),
          decoration: BoxDecoration(
            color: isSelected
                ? tokens.taskFilterChipSelectedBackground
                : tokens.taskFilterChipUnselectedBackground,
            borderRadius: BorderRadius.circular(_taskChipRadius),
            border: Border.all(
              color: isSelected
                  ? tokens.taskFilterChipSelectedBorder
                  : tokens.taskFilterChipUnselectedBorder,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            switchInCurve: Curves.easeInOut,
            switchOutCurve: Curves.easeInOut,
            child: Row(
              key: ValueKey('$label-$isSelected-$showCheckIcon'),
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showCheckIcon && isSelected) ...[
                  Icon(
                    Icons.check_rounded,
                    size: 12,
                    color: tokens.taskFilterChipSelectedText,
                  ),
                  SizedBox(width: spacing.s2 - 2),
                ],
                Text(
                  label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: isSelected
                        ? tokens.taskFilterChipSelectedText
                        : tokens.taskFilterChipUnselectedText,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    fontSize: 13,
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
