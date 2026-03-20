import 'package:flutter/material.dart';

import '../../../core/theme/design_tokens.dart';
import 'selection_modal.dart';

class AddTaskModal extends StatefulWidget {
  const AddTaskModal({super.key});

  static Future<void> show(BuildContext context) {
    return ThemeAwareBottomSheet.showCustom<void>(
      context,
      useRootNavigator: true,
      barrierTint: Colors.black.withValues(alpha: 0.60),
      title: 'Add New Task',
      contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      maxHeightFactor: 0.72,
      builder: (_) => const AddTaskModal(),
    );
  }

  @override
  State<AddTaskModal> createState() => _AddTaskModalState();
}

class _AddTaskModalState extends State<AddTaskModal> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TaskInputField(
              controller: _titleController,
              hintText: 'What needs to be done?',
              maxLines: 1,
              minLines: 1,
            ),
            const SizedBox(height: 10),
            _TaskInputField(
              controller: _descriptionController,
              hintText: 'Add details...',
              maxLines: 4,
              minLines: 3,
              height: 88,
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _TaskMetaPill(
                  icon: Icons.calendar_today_rounded,
                  label: 'Set Due Date',
                  tone: _TaskMetaTone.info,
                ),
                _TaskMetaPill(
                  icon: Icons.flag_rounded,
                  label: 'Priority',
                  tone: _TaskMetaTone.warning,
                ),
                _TaskMetaPill(
                  icon: Icons.label_rounded,
                  label: 'Label',
                  tone: _TaskMetaTone.accent,
                ),
              ],
            ),
            const SizedBox(height: 20),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _titleController,
              builder: (context, value, _) {
                final isEnabled = value.text.trim().isNotEmpty;
                return SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton.icon(
                    // CTA'yi baslik bosken disable ediyoruz; boylece sheet
                    // kapansa bile anlamsiz/eksik task olusumu daha UI
                    // seviyesinde engelleniyor.
                    onPressed: isEnabled
                        ? () => Navigator.of(context).pop()
                        : null,
                    iconAlignment: IconAlignment.end,
                    style: FilledButton.styleFrom(
                      // Primary CTA'larda tam doygun accent kullaniyoruz;
                      // daha soluk tonlar sadece arka plan tint'leri icin.
                      backgroundColor: tokens.borderAccent,
                      disabledBackgroundColor: tokens.borderAccent.withValues(
                        alpha: 0.35,
                      ),
                      foregroundColor: Colors.white,
                      disabledForegroundColor: Colors.white.withValues(
                        alpha: 0.45,
                      ),
                      elevation: 0,
                      shadowColor: tokens.borderAccent.withValues(alpha: 0.35),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                    label: Text(
                      'Add Task',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskInputField extends StatelessWidget {
  const _TaskInputField({
    required this.controller,
    required this.hintText,
    required this.maxLines,
    required this.minLines,
    this.height = 52,
  });

  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  final int minLines;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final borderRadius = BorderRadius.circular(12);

    return SizedBox(
      height: height,
      child: TextField(
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        cursorColor: tokens.borderAccent,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: tokens.textPrimary,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: theme.textTheme.bodyMedium?.copyWith(
            color: tokens.textTertiary,
            fontSize: maxLines == 1 ? 14 : 13,
          ),
          filled: true,
          fillColor: tokens.surfaceSunken,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(color: tokens.borderAccent, width: 1.5),
          ),
          border: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: BorderSide(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
        ),
      ),
    );
  }
}

enum _TaskMetaTone { info, warning, accent }

class _TaskMetaPill extends StatelessWidget {
  const _TaskMetaPill({
    required this.icon,
    required this.label,
    required this.tone,
  });

  final IconData icon;
  final String label;
  final _TaskMetaTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    final iconColor = switch (tone) {
      _TaskMetaTone.info => tokens.semanticInfo,
      _TaskMetaTone.warning => tokens.semanticWarning,
      _TaskMetaTone.accent => tokens.accentPrimaryDim,
    };

    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: tokens.taskFilterChipUnselectedBackground,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: iconColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: tokens.taskFilterChipUnselectedText,
              fontWeight: FontWeight.w500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
