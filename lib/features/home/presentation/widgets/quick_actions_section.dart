import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../../../shared/widgets/modals/add_task_modal.dart';
import './quick_action_tile.dart';
import './section_header.dart';

/// A section displaying quick action tiles.
class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: l10n.homeQuickActionsTitle),
        SizedBox(height: spacing.s10),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.s6),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = (constraints.maxWidth - spacing.s4) / 2;

              return Wrap(
                spacing: spacing.s4,
                runSpacing: spacing.s3,
                children: [
                  SizedBox(
                    width: itemWidth,
                    child: QuickActionTile(
                      icon: Icons.add_rounded,
                      label: l10n.homeQuickActionAddTask,
                      color: tokens.accentPrimary,
                      onTap: () => AddTaskModal.show(context),
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: QuickActionTile(
                      icon: Icons.calendar_today_rounded,
                      label: l10n.homeQuickActionCalendar,
                      color: tokens.accentSecondary,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: QuickActionTile(
                      icon: Icons.center_focus_strong_rounded,
                      label: l10n.homeQuickActionFocus,
                      color: tokens.accentTertiary,
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: QuickActionTile(
                      icon: Icons.analytics_rounded,
                      label: l10n.homeQuickActionAnalytics,
                      color: Colors.indigoAccent,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
