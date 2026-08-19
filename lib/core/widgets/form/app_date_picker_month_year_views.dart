import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

class AppDatePickerMonthView extends StatelessWidget {
  const AppDatePickerMonthView({
    required this.displayedYear,
    required this.displayedMonth,
    required this.firstDate,
    required this.lastDate,
    required this.onSelectMonth,
    super.key,
  });

  final int displayedYear;
  final int displayedMonth;
  final DateTime firstDate;
  final DateTime lastDate;
  final ValueChanged<int> onSelectMonth;

  bool _isMonthEnabled(int month) {
    final firstOfMonth = DateTime(displayedYear, month);
    final lastOfMonth = DateTime(displayedYear, month + 1, 0);
    return !lastOfMonth.isBefore(firstDate) && !firstOfMonth.isAfter(lastDate);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();

    return GridView.builder(
      key: const ValueKey('datePickerMonthView'),
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.8,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: 12,
      itemBuilder: (context, index) {
        final month = index + 1;
        final enabled = _isMonthEnabled(month);
        final selected = month == displayedMonth;
        final label = DateFormat.MMMM(locale).format(DateTime(2000, month));

        return Opacity(
          opacity: enabled ? 1 : 0.4,
          child: Material(
            color: selected ? theme.colors.accentPrimary : Colors.transparent,
            borderRadius: BorderRadius.circular(theme.spacing.radiusLg),
            child: InkWell(
              key: ValueKey('datePickerMonth-$month'),
              onTap: enabled ? () => onSelectMonth(month) : null,
              borderRadius: BorderRadius.circular(theme.spacing.radiusLg),
              child: Center(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: selected
                        ? theme.colors.textOnAccent
                        : enabled
                        ? theme.colors.textPrimary
                        : theme.colors.textTertiary,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class AppDatePickerYearView extends StatelessWidget {
  const AppDatePickerYearView({
    required this.firstDate,
    required this.lastDate,
    required this.displayedYear,
    required this.onSelectYear,
    super.key,
  });

  final DateTime firstDate;
  final DateTime lastDate;
  final int displayedYear;
  final ValueChanged<int> onSelectYear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final years = [
      for (var year = firstDate.year; year <= lastDate.year; year++) year,
    ];

    return GridView.builder(
      key: const ValueKey('datePickerYearView'),
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 2.1,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: years.length,
      itemBuilder: (context, index) {
        final year = years[index];
        final selected = year == displayedYear;
        return Material(
          color: selected ? theme.colors.accentPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(theme.spacing.radiusLg),
          child: InkWell(
            key: ValueKey('datePickerYear-$year'),
            onTap: () => onSelectYear(year),
            borderRadius: BorderRadius.circular(theme.spacing.radiusLg),
            child: Center(
              child: Text(
                '$year',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: selected
                      ? theme.colors.textOnAccent
                      : theme.colors.textPrimary,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
