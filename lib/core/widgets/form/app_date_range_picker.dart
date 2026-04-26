import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../compound/app_bottom_sheet.dart';
import '../primitive/app_button.dart';
import '../primitive/app_text_field.dart';

/// Başlangıç ve bitiş tarihi seçimini tek bir takvim akışıyla sunar.
///
/// Rezervasyon, rapor filtreleme ve dönem bazlı analiz ekranlarında kullanılır.
/// Köprü highlight yaklaşımıyla seçili aralığın tamamını görsel olarak işler.
class AppDateRangePicker extends StatelessWidget {
  const AppDateRangePicker({
    required this.onRangeSelected,
    super.key,
    this.initialRange,
    this.firstDate,
    this.lastDate,
    this.startLabel = 'Start Date',
    this.endLabel = 'End Date',
    this.sheetTitle = 'Select Date Range',
    this.applyLabel = 'Apply Range',
  });

  final DateTimeRange? initialRange;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final ValueChanged<DateTimeRange> onRangeSelected;
  final String startLabel;
  final String endLabel;
  final String sheetTitle;
  final String applyLabel;

  DateTime get _resolvedFirstDate =>
      _dateOnly(firstDate ?? DateTime(DateTime.now().year - 10));
  DateTime get _resolvedLastDate =>
      _dateOnly(lastDate ?? DateTime(DateTime.now().year + 10, 12, 31));

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);

    return Row(
      children: [
        Expanded(
          child: AppTextField(
            label: startLabel,
            value: initialRange == null
                ? ''
                : localizations.formatMediumDate(initialRange!.start),
            hintText: startLabel,
            readOnly: true,
            onTap: () => _openPicker(context),
            trailing: const Icon(LucideIcons.calendar, size: 18),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AppTextField(
            label: endLabel,
            value: initialRange == null
                ? ''
                : localizations.formatMediumDate(initialRange!.end),
            hintText: endLabel,
            readOnly: true,
            onTap: () => _openPicker(context),
            trailing: const Icon(LucideIcons.calendar, size: 18),
          ),
        ),
      ],
    );
  }

  Future<void> _openPicker(BuildContext context) async {
    final selected = await AppBottomSheet.showCustom<DateTimeRange>(
      context,
      title: sheetTitle,
      maxHeightFactor: 0.84,
      builder: (_) => _AppDateRangePickerSheet(
        initialRange: initialRange,
        firstDate: _resolvedFirstDate,
        lastDate: _resolvedLastDate,
        applyLabel: applyLabel,
      ),
    );

    if (selected != null) {
      onRangeSelected(selected);
    }
  }
}

class _AppDateRangePickerSheet extends StatefulWidget {
  const _AppDateRangePickerSheet({
    required this.initialRange,
    required this.firstDate,
    required this.lastDate,
    required this.applyLabel,
  });

  final DateTimeRange? initialRange;
  final DateTime firstDate;
  final DateTime lastDate;
  final String applyLabel;

  @override
  State<_AppDateRangePickerSheet> createState() =>
      _AppDateRangePickerSheetState();
}

class _AppDateRangePickerSheetState extends State<_AppDateRangePickerSheet> {
  late DateTime _displayedMonth;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  void initState() {
    super.initState();
    _startDate = widget.initialRange == null
        ? null
        : _dateOnly(widget.initialRange!.start);
    _endDate = widget.initialRange == null
        ? null
        : _dateOnly(widget.initialRange!.end);
    _displayedMonth = DateTime(
      (_startDate ?? DateTime.now()).year,
      (_startDate ?? DateTime.now()).month,
    );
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
            children: [
              _buildHeader(context),
              SizedBox(height: spacing.s4),
              Row(
                children: List.generate(7, (index) {
                  final weekday = localizations.narrowWeekdays[index];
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
              SizedBox(height: spacing.s3),
              for (final week in weeks) ...[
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
            ],
          ),
        ),
        SizedBox(height: spacing.s4),
        if (_startDate != null || _endDate != null)
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _selectionLabel(localizations),
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.textSecondary,
              ),
            ),
          ),
        SizedBox(height: spacing.s6),
        AppButton.primary(
          isFullWidth: true,
          onPressed: _startDate != null && _endDate != null
              ? () => Navigator.of(
                  context,
                ).pop(DateTimeRange(start: _startDate!, end: _endDate!))
              : null,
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
        Expanded(
          child: Text(
            MaterialLocalizations.of(context).formatMonthYear(_displayedMonth),
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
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
    final isStart = _startDate != null && _isSameDate(day, _startDate!);
    final isEnd = _endDate != null && _isSameDate(day, _endDate!);
    final isSelected = isStart || isEnd;
    final isInRange =
        _startDate != null &&
        _endDate != null &&
        day.isAfter(_startDate!) &&
        day.isBefore(_endDate!);

    final rangeDecoration = BoxDecoration(
      color: isInRange || isSelected
          ? colors.accentPrimarySubtle
          : Colors.transparent,
      borderRadius: BorderRadius.horizontal(
        left: Radius.circular(isStart ? spacing.radiusFull : 0),
        right: Radius.circular(isEnd ? spacing.radiusFull : 0),
      ),
    );

    return Opacity(
      opacity: isDisabled ? 0.45 : 1,
      child: InkWell(
        onTap: isDisabled ? null : () => _onDaySelected(day),
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        child: SizedBox(
          height: 40,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: DecoratedBox(decoration: rangeDecoration),
                ),
              ),
              Container(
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
            ],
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

    return [for (var i = 0; i < cells.length; i += 7) cells.sublist(i, i + 7)];
  }

  void _onDaySelected(DateTime day) {
    setState(() {
      if (_startDate == null || (_startDate != null && _endDate != null)) {
        _startDate = day;
        _endDate = null;
        return;
      }

      if (day.isBefore(_startDate!)) {
        _startDate = day;
        return;
      }

      _endDate = day;
    });
  }

  String _selectionLabel(MaterialLocalizations localizations) {
    final startText = _startDate == null
        ? '...'
        : localizations.formatShortDate(_startDate!);
    final endText = _endDate == null
        ? '...'
        : localizations.formatShortDate(_endDate!);
    return '$startText - $endText';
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
