import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';

class SelectionOption<T> {
  final String label;
  final T value;
  final IconData? icon;

  const SelectionOption({
    required this.label,
    required this.value,
    this.icon,
  });
}

class SelectionModal<T> extends StatelessWidget {
  final String title;
  final List<SelectionOption<T>> options;
  final T currentSelection;
  final ValueChanged<T> onSelected;

  const SelectionModal({
    super.key,
    required this.title,
    required this.options,
    required this.currentSelection,
    required this.onSelected,
  });

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required List<SelectionOption<T>> options,
    required T currentSelection,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => SelectionModal<T>(
        title: title,
        options: options,
        currentSelection: currentSelection,
        onSelected: (value) => Navigator.pop(context, value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    return Container(
      decoration: BoxDecoration(
        color: tokens.bgPrimary,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 40,
            spreadRadius: 10,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          // Drag Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: tokens.textTertiary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, color: tokens.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Options List
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
              itemCount: options.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final option = options[index];
                final isSelected = option.value == currentSelection;

                return InkWell(
                  onTap: () => onSelected(option.value),
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                    decoration: BoxDecoration(
                      color: isSelected 
                        ? tokens.accentPrimary.withValues(alpha: 0.08)
                        : tokens.bgSecondary.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isSelected 
                          ? tokens.accentPrimary.withValues(alpha: 0.3)
                          : tokens.borderDefault.withValues(alpha: 0.3),
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        if (option.icon != null) ...[
                          Icon(
                            option.icon,
                            color: isSelected ? tokens.accentPrimary : tokens.textSecondary,
                            size: 22,
                          ),
                          const SizedBox(width: 16),
                        ],
                        Text(
                          option.label,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: isSelected ? tokens.textPrimary : tokens.textSecondary,
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        if (isSelected)
                          Icon(
                            Icons.check_circle_rounded,
                            color: tokens.accentPrimary,
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
