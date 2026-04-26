import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../compound/app_bottom_sheet.dart';
import '../primitive/app_button.dart';
import '../primitive/app_text_field.dart';

/// Saat seçimi için bottom sheet tabanlı form alanını sunar.
///
/// Toplantı, hatırlatıcı ve görev planlama akışlarında kullanılır. Alan
/// dokunulduğunda wheel picker açılır ve seçim onay ile dışarı aktarılır.
class AppTimePicker extends StatelessWidget {
  const AppTimePicker({
    required this.onTimeSelected,
    super.key,
    this.initialTime,
    this.use24HourFormat = false,
    this.labelText,
    this.hintText = 'Select time',
    this.sheetTitle,
    this.applyLabel = 'Apply Time',
    this.enabled = true,
  });

  final TimeOfDay? initialTime;
  final ValueChanged<TimeOfDay> onTimeSelected;
  final bool use24HourFormat;
  final String? labelText;
  final String hintText;
  final String? sheetTitle;
  final String applyLabel;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final effective24HourFormat =
        use24HourFormat || MediaQuery.of(context).alwaysUse24HourFormat;

    return AppTextField(
      label: labelText ?? '',
      value: _formatTime(
        context,
        initialTime ?? TimeOfDay.now(),
        effective24HourFormat,
      ),
      hintText: hintText,
      enabled: enabled,
      readOnly: true,
      onTap: enabled ? () => _openPicker(context, effective24HourFormat) : null,
      trailing: const Icon(LucideIcons.clock3),
    );
  }

  Future<void> _openPicker(BuildContext context, bool use24Hour) async {
    final selected = await AppBottomSheet.showCustom<TimeOfDay>(
      context,
      title: sheetTitle ?? labelText ?? 'Select Time',
      maxHeightFactor: 0.62,
      builder: (_) => _AppTimePickerSheet(
        initialTime: initialTime ?? TimeOfDay.now(),
        use24HourFormat: use24Hour,
        applyLabel: applyLabel,
      ),
    );

    if (selected != null) {
      onTimeSelected(selected);
    }
  }

  String _formatTime(BuildContext context, TimeOfDay time, bool use24Hour) {
    final materialLocalizations = MaterialLocalizations.of(context);
    return materialLocalizations.formatTimeOfDay(
      time,
      alwaysUse24HourFormat: use24Hour,
    );
  }
}

class _AppTimePickerSheet extends StatefulWidget {
  const _AppTimePickerSheet({
    required this.initialTime,
    required this.use24HourFormat,
    required this.applyLabel,
  });

  final TimeOfDay initialTime;
  final bool use24HourFormat;
  final String applyLabel;

  @override
  State<_AppTimePickerSheet> createState() => _AppTimePickerSheetState();
}

class _AppTimePickerSheetState extends State<_AppTimePickerSheet> {
  late int _hour;
  late int _minute;
  late bool _isAm;

  @override
  void initState() {
    super.initState();
    _hour = widget.initialTime.hour;
    _minute = widget.initialTime.minute;
    _isAm = widget.initialTime.period == DayPeriod.am;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 220,
          decoration: BoxDecoration(
            color: colors.surfaceSunken,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(color: colors.borderDefault),
          ),
          child: Row(
            children: [
              Expanded(
                child: _buildPicker(
                  context,
                  initialItem: widget.use24HourFormat
                      ? _hour
                      : ((_hour % 12 == 0 ? 12 : _hour % 12) - 1),
                  itemCount: widget.use24HourFormat ? 24 : 12,
                  labelBuilder: (index) => widget.use24HourFormat
                      ? index.toString().padLeft(2, '0')
                      : (index + 1).toString().padLeft(2, '0'),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      final hourValue = widget.use24HourFormat
                          ? index
                          : index + 1;
                      if (widget.use24HourFormat) {
                        _hour = hourValue;
                      } else {
                        final baseHour = hourValue % 12;
                        _hour = _isAm ? baseHour : baseHour + 12;
                      }
                    });
                  },
                ),
              ),
              Text(
                ':',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Expanded(
                child: _buildPicker(
                  context,
                  initialItem: _minute,
                  itemCount: 60,
                  labelBuilder: (index) => index.toString().padLeft(2, '0'),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      _minute = index;
                    });
                  },
                ),
              ),
              if (!widget.use24HourFormat)
                Expanded(
                  child: _buildPicker(
                    context,
                    initialItem: _isAm ? 0 : 1,
                    itemCount: 2,
                    labelBuilder: (index) => index == 0 ? 'AM' : 'PM',
                    onSelectedItemChanged: (index) {
                      setState(() {
                        _isAm = index == 0;
                        final currentHour = _hour % 12;
                        _hour = _isAm ? currentHour : currentHour + 12;
                      });
                    },
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: spacing.s6),
        AppButton.primary(
          isFullWidth: true,
          onPressed: () => Navigator.of(
            context,
          ).pop(TimeOfDay(hour: _hour, minute: _minute)),
          child: Text(widget.applyLabel),
        ),
      ],
    );
  }

  Widget _buildPicker(
    BuildContext context, {
    required int initialItem,
    required int itemCount,
    required String Function(int index) labelBuilder,
    required ValueChanged<int> onSelectedItemChanged,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colors;

    return CupertinoPicker(
      scrollController: FixedExtentScrollController(initialItem: initialItem),
      itemExtent: 40,
      selectionOverlay: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: colors.accentPrimarySubtle,
          border: Border.all(color: colors.borderAccent.withValues(alpha: 0.4)),
        ),
      ),
      onSelectedItemChanged: onSelectedItemChanged,
      children: List<Widget>.generate(
        itemCount,
        (index) => Center(
          child: Text(
            labelBuilder(index),
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
