import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/system_ui_style.dart';
import '../../../../core/widgets/primitive/index.dart';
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
  final Set<int> _readItemIds = {2, 4};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final notifications = _buildNotificationData(l10n, tokens);
    final allRead = notifications.every(
      (item) => _readItemIds.contains(item.id),
    );
    final visibleNotifications = _selectedSegment == 0
        ? notifications
        : notifications
              .where((item) => !_readItemIds.contains(item.id))
              .toList(growable: false);

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: appSystemUiOverlayStyle(theme),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_rounded, color: tokens.textSecondary),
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
            onPressed: allRead
                ? null
                : () {
                    setState(() {
                      _readItemIds.addAll(
                        notifications.map((notification) => notification.id),
                      );
                    });
                  },
            child: Text(
              l10n.notificationsMarkAllRead,
              style: theme.textTheme.labelMedium?.copyWith(
                color: allRead ? tokens.textTertiary : tokens.accentPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: spacing.s2),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          spacing.s6,
          spacing.s4,
          spacing.s6,
          spacing.s12 + spacing.s8,
        ),
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(bottom: spacing.s4),
            padding: EdgeInsets.symmetric(
              vertical: spacing.s2,
              horizontal: spacing.s4,
            ),
            decoration: BoxDecoration(
              color: tokens.borderAccent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(spacing.radiusSm),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 14,
                  color: tokens.borderAccent,
                ),
                SizedBox(width: spacing.s2),
                Expanded(
                  child: Text(
                    l10n.notificationsShowcaseNotice,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: tokens.borderAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Segmented Control
          Row(
            children: [
              AppSegmentedControl<int>(
                values: const [0, 1],
                labels: {
                  0: l10n.notificationsSegmentAll,
                  1: l10n.notificationsSegmentUnread,
                },
                selectedValue: _selectedSegment,
                onValueChanged: (value) =>
                    setState(() => _selectedSegment = value),
              ),
            ],
          ),

          SizedBox(height: spacing.s8),

          if (visibleNotifications.isEmpty)
            _buildEmptyState(context)
          else
            ...visibleNotifications.map((notification) {
              final isUnread = !_readItemIds.contains(notification.id);
              return _buildNotificationItem(
                context,
                isUnread: isUnread,
                avatarLabel: notification.avatarLabel,
                icon: notification.icon,
                iconColor: notification.iconColor,
                title: notification.title,
                action: notification.action,
                time: notification.time,
                subtext: notification.subtext,
                onTap: isUnread
                    ? () => setState(() => _readItemIds.add(notification.id))
                    : null,
              );
            }),
        ],
      ),
    );
  }

  List<_NotificationItemData> _buildNotificationData(
    AppLocalizations l10n,
    AppColors tokens,
  ) {
    return [
      _NotificationItemData(
        id: 1,
        avatarLabel: l10n.notificationsPersonAlex,
        title: l10n.notificationsPersonAlex,
        action: l10n.notificationsItemOneAction,
        time: l10n.notificationsItemOneTime,
        subtext: l10n.notificationsItemOneSubtext,
      ),
      _NotificationItemData(
        id: 2,
        avatarLabel: l10n.notificationsPersonSarah,
        title: l10n.notificationsPersonSarah,
        action: l10n.notificationsItemTwoAction,
        time: l10n.notificationsItemTwoTime,
        subtext: l10n.notificationsItemTwoSubtext,
      ),
      _NotificationItemData(
        id: 3,
        icon: Icons.security,
        iconColor: tokens.accentPrimary,
        title: l10n.notificationsItemThreeTitle,
        action: l10n.notificationsItemThreeAction,
        time: l10n.notificationsItemThreeTime,
        subtext: l10n.notificationsItemThreeSubtext,
      ),
      _NotificationItemData(
        id: 4,
        avatarLabel: l10n.notificationsPersonMarcus,
        title: l10n.notificationsPersonMarcus,
        action: l10n.notificationsItemFourAction,
        time: l10n.notificationsItemFourTime,
        subtext: l10n.notificationsItemFourSubtext,
      ),
    ];
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(top: spacing.s12),
      child: Center(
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
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: spacing.s1 / 2),
        padding: EdgeInsets.symmetric(
          horizontal: spacing.s4,
          vertical: spacing.s3,
        ),
        decoration: BoxDecoration(
          color: isUnread ? tokens.bgSecondary : Colors.transparent,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            if (isUnread)
              Positioned(
                left: -spacing.s2,
                top: spacing.s4 - 1,
                child: Container(
                  width: spacing.s2,
                  height: spacing.s2,
                  decoration: BoxDecoration(
                    color: tokens.accentPrimary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: tokens.accentPrimary.withValues(alpha: 0.6),
                        blurRadius: spacing.s2,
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
                SizedBox(width: spacing.s3 + spacing.s1 / 2),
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
                            style: theme.textTheme.numeric.copyWith(
                              color: tokens.textTertiary.withValues(alpha: 0.7),
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: spacing.s1 / 2),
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
      ),
    );
  }
}

class _NotificationItemData {
  const _NotificationItemData({
    required this.id,
    required this.title,
    required this.action,
    required this.time,
    required this.subtext,
    this.avatarLabel,
    this.icon,
    this.iconColor,
  });

  final int id;
  final String title;
  final String action;
  final String time;
  final String subtext;
  final String? avatarLabel;
  final IconData? icon;
  final Color? iconColor;
}
