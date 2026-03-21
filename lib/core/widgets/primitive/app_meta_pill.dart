import 'package:flutter/material.dart';
import '../../theme/design_tokens.dart';

enum AppMetaPillTone { info, warning, accent }

/// A small, themed pill component for displaying metadata like dates, priorities, or labels.
///
/// Extracted from the task modal to be a reusable core component.
class AppMetaPill extends StatelessWidget {
  const AppMetaPill({
    required this.icon,
    required this.label,
    super.key,
    this.tone = AppMetaPillTone.info,
  });

  final IconData icon;
  final String label;
  final AppMetaPillTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    final colorSet = switch (tone) {
      AppMetaPillTone.info => (
        icon: tokens.semanticInfo,
        bg: tokens.taskFilterChipUnselectedBackground,
      ),
      AppMetaPillTone.warning => (
        icon: tokens.semanticWarning,
        bg: tokens.taskFilterChipUnselectedBackground,
      ),
      AppMetaPillTone.accent => (
        icon: tokens.accentPrimaryDim,
        bg: tokens.taskFilterChipUnselectedBackground,
      ),
    };

    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: colorSet.bg,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: colorSet.icon),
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
