import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../compound/app_bottom_sheet.dart';
import '../primitive/app_button.dart';
import '../primitive/app_text_field.dart';

/// Takvim tabanlı tek tarih seçimi alanını sunar.
///
/// Görev oluşturma, planlama ve teslim tarihi girişlerinde kullanılır.
/// Alan, `AppTextField` ile aynı görsel yüzeyi kullanır ve seçimi bottom
/// sheet içindeki temalı takvimden yapar.
class AppDatePicker extends StatelessWidget {
  const AppDatePicker({
    required this.onDateSelected,
    super.key,
    this.initialDate,
    this.firstDate,
    this.lastDate,
    this.labelText,
    this.hintText,
    this.sheetTitle,
    this.applyLabel = 'Apply Date',
    this.enabled = true,
  });

  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final ValueChanged<DateTime> onDateSelected;
  final String? labelText;
  final String? hintText;
  final String? sheetTitle;
  final String applyLabel;
  final bool enabled;

  DateTime get _resolvedInitialDate => _dateOnly(initialDate ?? DateTime.now());
  DateTime get _resolvedFirstDate =>
      _dateOnly(firstDate ?? DateTime(DateTime.now().year - 10));
  DateTime get _resolvedLastDate =>
      _dateOnly(lastDate ?? DateTime(DateTime.now().year + 10, 12, 31));

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: labelText ?? '',
      value: initialDate == null
          ? ''
          : MaterialLocalizations.of(context).formatMediumDate(initialDate!),
      hintText: hintText ?? 'Select date',
      enabled: enabled,
      readOnly: true,
      onTap: enabled ? () => _openPicker(context) : null,
      trailing: const Icon(LucideIcons.calendar, size: 18),
    );
  }

  Future<void> _openPicker(BuildContext context) async {
    final selected = await AppBottomSheet.showCustom<DateTime>(
      context,
      title: sheetTitle ?? labelText ?? 'Select Date',
      maxHeightFactor: 0.82,
      builder: (_) => _AppDatePickerSheet(
        initialDate: _resolvedInitialDate,
        firstDate: _resolvedFirstDate,
        lastDate: _resolvedLastDate,
        applyLabel: applyLabel,
      ),
    );

    if (selected != null) {
      onDateSelected(selected);
    }
  }
}

class _AppDatePickerSheet extends StatefulWidget {
  const _AppDatePickerSheet({
    required this.initialDate,
    required this.firstDate,
    required this.lastDate,
    required this.applyLabel,
  });

  final DateTime initialDate;
  final DateTime firstDate;
  final DateTime lastDate;
  final String applyLabel;

  @override
  State<_AppDatePickerSheet> createState() => _AppDatePickerSheetState();
}

class _AppDatePickerSheetState extends State<_AppDatePickerSheet> {
  late DateTime _displayedMonth;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _displayedMonth = DateTime(_selectedDate.year, _selectedDate.month);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final localizations = MaterialLocalizations.of(context);
    final weeks = _buildWeeks(localizations);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(spacing.s4),
          decoration: BoxDecoration(
            color: colors.surfaceSunken,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(color: colors.borderDefault),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(context),
              SizedBox(height: spacing.s3),
              Row(
                children: List.generate(7, (index) {
                  // MaterialLocalizations.narrowWeekdays starts with Sunday (index 0).
                  // We must shift it based on firstDayOfWeekIndex (0=Sun, 1=Mon, etc).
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
          ),
        ),
        SizedBox(height: spacing.s4),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            localizations.formatFullDate(_selectedDate),
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.textSecondary,
            ),
          ),
        ),
        SizedBox(height: spacing.s6),
        AppButton.primary(
          isFullWidth: true,
          onPressed: () => Navigator.of(context).pop(_selectedDate),
          child: Text(widget.applyLabel),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final canGoPrevious = !_isSameMonth(
      _displayedMonth,
      DateTime(widget.firstDate.year, widget.firstDate.month),
    );
    final canGoNext = !_isSameMonth(
      _displayedMonth,
      DateTime(widget.lastDate.year, widget.lastDate.month),
    );

    return Row(
      children: [
        Expanded(
          child: Text(
            MaterialLocalizations.of(context).formatMonthYear(_displayedMonth),
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        IconButton(
          onPressed: canGoPrevious
              ? () {
                  setState(() {
                    _displayedMonth = DateTime(
                      _displayedMonth.year,
                      _displayedMonth.month - 1,
                    );
                  });
                }
              : null,
          icon: const Icon(LucideIcons.chevronLeft),
        ),
        IconButton(
          onPressed: canGoNext
              ? () {
                  setState(() {
                    _displayedMonth = DateTime(
                      _displayedMonth.year,
                      _displayedMonth.month + 1,
                    );
                  });
                }
              : null,
          icon: const Icon(LucideIcons.chevronRight),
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

    final isDisabled =
        day.isBefore(widget.firstDate) || day.isAfter(widget.lastDate);
    final isToday = _isSameDate(day, DateTime.now());
    final isSelected = _isSameDate(day, _selectedDate);

    return Opacity(
      opacity: isDisabled ? 0.45 : 1,
      child: InkWell(
        onTap: isDisabled
            ? null
            : () {
                setState(() {
                  _selectedDate = _dateOnly(day);
                });
              },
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

  List<List<DateTime?>> _buildWeeks(MaterialLocalizations localizations) {
    final daysInMonth = DateUtils.getDaysInMonth(
      _displayedMonth.year,
      _displayedMonth.month,
    );
    final offset = DateUtils.firstDayOffset(
      _displayedMonth.year,
      _displayedMonth.month,
      localizations,
    );

    final cells = List<DateTime?>.filled(offset, null, growable: true);
    for (var day = 1; day <= daysInMonth; day++) {
      cells.add(DateTime(_displayedMonth.year, _displayedMonth.month, day));
    }
    while (cells.length % 7 != 0) {
      cells.add(null);
    }

    return [
      for (var index = 0; index < cells.length; index += 7)
        cells.sublist(index, index + 7),
    ];
  }
}

bool _isSameDate(DateTime left, DateTime right) {
  return left.year == right.year &&
      left.month == right.month &&
      left.day == right.day;
}

bool _isSameMonth(DateTime left, DateTime right) {
  return left.year == right.year && left.month == right.month;
}

DateTime _dateOnly(DateTime value) =>
    DateTime(value.year, value.month, value.day);
