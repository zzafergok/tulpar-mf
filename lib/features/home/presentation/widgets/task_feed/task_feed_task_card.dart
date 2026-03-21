import 'package:flutter/material.dart';
import '../../../../../core/theme/design_tokens.dart';
import '../../../domain/entities/task_item.dart';

class TaskFeedTaskCard extends StatefulWidget {
  const TaskFeedTaskCard({
    required this.task,
    required this.onTap,
    super.key,
  });

  final TaskItem task;
  final VoidCallback onTap;

  @override
  State<TaskFeedTaskCard> createState() => TaskFeedTaskCardState();
}

class TaskFeedTaskCardState extends State<TaskFeedTaskCard> {
  bool _isPressed = false;

  // Kart tiklamasinda kisa bir pulse verip tamamlandi durumunu degistiriyoruz.
  Future<void> _handleTap() async {
    setState(() => _isPressed = true);
    await Future<void>.delayed(const Duration(milliseconds: 80));
    if (mounted) {
      setState(() => _isPressed = false);
    }
    widget.onTap();
  }

  IconData _resolveTaskIcon(String key) {
    switch (key) {
      case 'auto_awesome_rounded':
        return Icons.auto_awesome_rounded;
      case 'analytics_rounded':
        return Icons.analytics_rounded;
      case 'code_rounded':
        return Icons.code_rounded;
      case 'brush_rounded':
        return Icons.brush_rounded;
      case 'groups_rounded':
        return Icons.groups_rounded;
      case 'check_circle_rounded':
        return Icons.check_circle_rounded;
      case 'edit_note_rounded':
        return Icons.edit_note_rounded;
      default:
        return Icons.task_alt_rounded;
    }
  }

  Color _resolveTaskColor(String hex) {
    try {
      final cleaned = hex.replaceFirst('#', '');
      final buffer = StringBuffer();
      if (cleaned.length == 6) buffer.write('ff');
      buffer.write(cleaned);
      return Color(int.parse(buffer.toString(), radix: 16));
    } catch (e) {
      assert(false, 'AppTaskCard: invalid color hex "$hex" — defaulting to grey. Fix the task data.');
      return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final isDark = theme.brightness == Brightness.dark;
    final isCompleted = widget.task.isCompleted;
    final defaultCardColor = isDark
        ? tokens.taskFilterSheetBackground
        : tokens.surfaceDefault;
    final cardColor = isCompleted
        ? (isDark ? const Color(0xFF16151F) : const Color(0xFFF0EEE9))
        : defaultCardColor;
    final titleColor = isCompleted
        ? (isDark ? const Color(0xFF4A4960) : const Color(0xFFA8A7BE))
        : tokens.textPrimary;
    final subtitleColor = isCompleted
        ? (isDark ? const Color(0xFF4A4960) : const Color(0xFFBEBCCC))
        : tokens.textSecondary;

    return AnimatedScale(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      scale: _isPressed ? 0.99 : 1,
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: cardColor,
            border: Border.all(color: tokens.borderDefault),
          ),
          child: Row(
            children: [
              AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: isCompleted ? 0.5 : 1,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? tokens.textTertiary.withValues(alpha: 0.10)
                            : _resolveTaskColor(widget.task.iconColorHex)
                                .withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Icon(
                      isCompleted
                          ? Icons.check_circle_rounded
                          : _resolveTaskIcon(widget.task.iconKey),
                      color: isCompleted
                          ? tokens.semanticSuccess
                          : _resolveTaskColor(widget.task.iconColorHex),
                      size: 18,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      style:
                          theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            height: 1.1,
                            color: titleColor,
                            decoration: isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            decorationColor: titleColor,
                          ) ??
                          TextStyle(color: titleColor),
                      child: Text(
                        widget.task.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 2),
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      style:
                          theme.textTheme.bodyMedium?.copyWith(
                            color: subtitleColor,
                            fontSize: 12,
                            height: 1.1,
                          ) ??
                          TextStyle(color: subtitleColor),
                      child: Text(
                        widget.task.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                child: isCompleted
                    ? Text(
                        'Done',
                        key: const ValueKey('done-label'),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: tokens.semanticSuccess,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      )
                    : Text(
                        widget.task.timeLabel,
                        key: ValueKey(widget.task.timeLabel),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: tokens.textTertiary,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
