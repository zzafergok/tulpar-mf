import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_calendar_utils.dart';

class AppDatePickerDayView extends StatelessWidget {
  const AppDatePickerDayView({
    required this.displayedMonth,
    required this.selectedDate,
    required this.firstDate,
    required this.lastDate,
    required this.onSelectDate,
    super.key,
  });

  final DateTime displayedMonth;
  final DateTime selectedDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<DateTime> onSelectDate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final localizations = MaterialLocalizations.of(context);
    final weeks = buildCalendarWeeks(displayedMonth, localizations);

    return Column(
      key: const ValueKey('datePickerDayView'),
      children: [
        Row(
          children: List.generate(7, (index) {
            final shiftedIndex =
                (index + localizations.firstDayOfWeekIndex) % 7;
            final weekday = localizations.narrowWeekdays[shiftedIndex];
            return Expanded(
              child: Center(
                child: Text(
                  weekday,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.textSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            );
          }),
        ),
        SizedBox(height: spacing.s2),
        for (final week in weeks)
          Row(
            children: [
              for (final day in week)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: _buildDayCell(context, day),
                  ),
                ),
            ],
          ),
      ],
    );
  }

  Widget _buildDayCell(BuildContext context, DateTime? day) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    if (day == null) {
      return const SizedBox(height: 40);
    }

    final isDisabled = day.isBefore(firstDate) || day.isAfter(lastDate);
    final isToday = isSameDate(day, DateTime.now());
    final isSelected = isSameDate(day, selectedDate);

    return Opacity(
      opacity: isDisabled ? 0.45 : 1,
      child: InkWell(
        key: ValueKey('datePickerDay-${day.day}'),
        onTap: isDisabled ? null : () => onSelectDate(dateOnly(day)),
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        child: SizedBox(
          height: 40,
          child: Center(
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? colors.accentPrimary : Colors.transparent,
                border: isToday && !isSelected
                    ? Border.all(color: colors.accentPrimarySubtle, width: 2)
                    : null,
              ),
              alignment: Alignment.center,
              child: Text(
                '${day.day}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: isSelected
                      ? colors.textOnAccent
                      : isDisabled
                      ? colors.textTertiary
                      : colors.textPrimary,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
