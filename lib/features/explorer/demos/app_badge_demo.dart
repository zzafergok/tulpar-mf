import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppBadge overlay ve sayısal durumlarını gerçek kullanım bağlamında gösterir.
class AppBadgeDemo extends StatelessWidget {
  const AppBadgeDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppBadge',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          const ExplorerDemoContainer(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                AppBadge.count(count: 1),
                AppBadge.count(count: 9),
                AppBadge.count(count: 99),
                AppBadge(label: '100+', tone: AppBadgeTone.primary),
                AppBadge.dot(),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Usage Context'),
          ExplorerDemoContainer(
            child: Row(
              children: [
                const Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AppAvatar(initials: 'AV'),
                    Positioned(
                      top: -2,
                      right: -2,
                      child: AppBadge.count(count: 4),
                    ),
                  ],
                ),
                const SizedBox(width: 32),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AppButton.icon(
                      onPressed: () {},
                      leading: const Icon(LucideIcons.bell),
                      child: const Text('Bildirim'),
                    ),
                    const Positioned(top: 4, right: 4, child: AppBadge.dot()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
