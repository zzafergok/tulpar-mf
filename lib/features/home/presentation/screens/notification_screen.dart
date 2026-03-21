import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/system_ui_style.dart';
import '../widgets/home_placeholders.dart';

/// Showcase screen. Uses static/local data intentionally.
/// To connect to a real data source, follow the standard Clean Architecture pattern:
/// provider → use case → repository → data source.
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _selectedSegment = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: appSystemUiOverlayStyle(theme),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.menu, color: tokens.textSecondary),
        ),
        title: Text(
          l10n.notificationsTitle,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: tokens.accentPrimary,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              l10n.notificationsMarkAllRead,
              style: theme.textTheme.labelMedium?.copyWith(
                color: tokens.accentPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(spacing.s6, spacing.s4, spacing.s6, 100),
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: tokens.borderAccent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline_rounded, size: 14, color: tokens.borderAccent),
                const SizedBox(width: 8),
                Text(
                  'SHOWCASE ONLY: Using static demo data',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: tokens.borderAccent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // Segmented Control
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: tokens.bgSecondary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _buildSegment(0, l10n.notificationsSegmentAll),
                    _buildSegment(1, l10n.notificationsSegmentUnread),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: spacing.s8),

          // Notification Items
          _buildNotificationItem(
            context,
            isUnread: true,
            avatarLabel: 'Alex Rivera',
            title: 'Alex Rivera',
            action: l10n.notificationsItemOneAction,
            time: l10n.notificationsItemOneTime,
            subtext: l10n.notificationsItemOneSubtext,
          ),

          _buildNotificationItem(
            context,
            isUnread: false,
            avatarLabel: 'Sarah Chen',
            title: 'Sarah Chen',
            action: l10n.notificationsItemTwoAction,
            time: l10n.notificationsItemTwoTime,
            subtext: l10n.notificationsItemTwoSubtext,
          ),

          _buildNotificationItem(
            context,
            isUnread: true,
            icon: Icons.security,
            iconColor: tokens.accentPrimary,
            title: l10n.notificationsItemThreeTitle,
            action: l10n.notificationsItemThreeAction,
            time: l10n.notificationsItemThreeTime,
            subtext: l10n.notificationsItemThreeSubtext,
          ),

          _buildNotificationItem(
            context,
            isUnread: false,
            avatarLabel: 'Marcus T.',
            title: 'Marcus T.',
            action: l10n.notificationsItemFourAction,
            time: l10n.notificationsItemFourTime,
            subtext: l10n.notificationsItemFourSubtext,
          ),

          // Empty State illustration (As a spacer suggestion for scroll)
          SizedBox(height: spacing.s12),
          Center(
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: tokens.bgSecondary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.notifications_off,
                    size: 40,
                    color: tokens.textTertiary.withValues(alpha: 0.3),
                  ),
                ),
                SizedBox(height: spacing.s6),
                Text(
                  l10n.notificationsEmptyTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: spacing.s2),
                Text(
                  l10n.notificationsEmptySubtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegment(int index, String label) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final isSelected = _selectedSegment == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedSegment = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? tokens.bgPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected ? tokens.textPrimary : tokens.textSecondary,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(
    BuildContext context, {
    required bool isUnread,
    required String title,
    required String action,
    required String time,
    required String subtext,
    String? avatarLabel,
    IconData? icon,
    Color? iconColor,
  }) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isUnread ? tokens.bgSecondary : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (isUnread)
            Positioned(
              left: -8,
              top: 15,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: tokens.accentPrimary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: tokens.accentPrimary.withValues(alpha: 0.6),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Avatar or Icon
              if (avatarLabel != null)
                HomePlaceholderAvatar(label: avatarLabel)
              else if (icon != null)
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: (iconColor ?? tokens.accentPrimary).withValues(
                      alpha: 0.1,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: iconColor ?? tokens.accentPrimary,
                  ),
                ),
              const SizedBox(width: 14),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: RichText(
                            overflow: TextOverflow.ellipsis,
                            text: TextSpan(
                              style: theme.textTheme.bodyMedium,
                              children: [
                                TextSpan(
                                  text: title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(text: action),
                              ],
                            ),
                          ),
                        ),
                        Text(
                          time,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: tokens.textTertiary.withValues(alpha: 0.7),
                            fontFamily: 'GeistMono',
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtext,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tokens.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
