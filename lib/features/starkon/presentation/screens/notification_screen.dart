import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/system_ui_style.dart';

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

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: starkonSystemUiOverlayStyle(theme),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.menu, color: tokens.textSecondary),
        ),
        title: Text(
          'Notifications',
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
              'Mark all read',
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
                    _buildSegment(0, 'All'),
                    _buildSegment(1, 'Unread'),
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
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuDhLVKtA6qBOiVZUQAJJdxuafP7uCPYaDtAZPfFWY1W0UBvPylUe3EvgxT1vuSxbgQaEbH1j563l27DMb0jSCWhD9Bt9ZnoZtCf-zfmkaQcgiafn04WznQN6XfN_4S4QDAKdoidQkxSUWiqHGfzEVLtcQaAqlMBL729G7Bcr8I3iX6UkqDTyzvwL3wzxFtX1erdU_QP6FQYN7uDapnekhd1l3lNjgBqSsdoyB03FyLATgxRlWPqoLVYawrOmBxiEg3ni7Nn2Q_drBM',
            title: 'Alex Rivera',
            action: ' liked your presentation',
            time: '2M AGO',
            subtext: '"The obsidian design language is stunning..."',
          ),

          _buildNotificationItem(
            context,
            isUnread: false,
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuB6ixMSNwHNkjJz3mdvA_qWBxA30pPs6A6r8fVenKJijzjNixPjshDWl9kBmTHkUmlD-PhlCCB0gLp8E0DhixDmUpWBfbc0gZGX7Vp4m8PuoVVMCiQgp8Ta7Be8FDRp2BPn_4HE0qN914AmxR8mo0duR-lBrnaQY7FZpuNDgWO3akYC9m8GjlcieWwkEd-Nxo-cQHH5I1y_o-bRUypIedK041vt0tv1WjUUVdEcCD1KCwUNCvqYfEad3rTi86Hav8_wM2YHjfMuGoQ',
            title: 'Sarah Chen',
            action: ' shared a new file with you',
            time: '1H AGO',
            subtext: 'Brand_Guidelines_v2.fig',
          ),

          _buildNotificationItem(
            context,
            isUnread: true,
            icon: Icons.security,
            iconColor: tokens.accentPrimary,
            title: 'Security Alert: ',
            action: 'New login from Safari on Mac',
            time: '4H AGO',
            subtext: 'San Francisco, United States',
          ),

          _buildNotificationItem(
            context,
            isUnread: false,
            imageUrl:
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBUjzREp6jQENzI6vKnVlafgj2H-4_9-9CdWEmZDO6rWEgTFbQWRjcoshbFQ0w6prLvCw3izUSVXdojqZ2JohlgkKGbu6A81Gmr1nM5rJ3pcUlQJ7FtnYj794wWDHZXmweT44HFi5GB2-R3SpSshEJtY0MN4x489KzS435-8px-MUpJyPbTrAemBp1qFTqKBArY0taq8ZscFJDjScAhf0-BWRDSBkn79WsUDsEMhEhGmL_NfgtYT_Ch-Km51Psacfg7NjfFgpAVp2U',
            title: 'Marcus T.',
            action: ' mentioned you in a comment',
            time: 'YESTERDAY',
            subtext: '@designer can we check the contrast here?',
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
                  'All caught up',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: spacing.s2),
                Text(
                  "You've cleared your inbox. No new\nnotifications to display at this time.",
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
    String? imageUrl,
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
              if (imageUrl != null)
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(imageUrl),
                  backgroundColor: tokens.bgSecondary,
                )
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
