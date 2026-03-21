import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppSlideAction ile gerçek swipe davranışını test eder.
class AppSlideActionDemo extends StatelessWidget {
  const AppSlideActionDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppSlideAction',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppAlert(
            variant: AppAlertVariant.info,
            message: 'Herhangi bir öğede sola kaydırarak aksiyonları açın.',
          ),
          const ExplorerSectionHeader(title: 'Swipe'),
          ExplorerDemoContainer(
            child: Column(
              children: List.generate(3, (index) {
                return AppListTile(
                  title: Text('Kaydırılabilir görev ${index + 1}'),
                  subtitle: const Text(
                    'Swipe left on any item to reveal actions',
                  ),
                  leading: const Icon(Icons.task_alt_rounded),
                  endActions: [
                    AppSlidableActionSpec(
                      icon: Icons.archive_outlined,
                      label: 'Arşivle',
                      backgroundColor: Theme.of(
                        context,
                      ).colors.taskSwipeArchiveBackground,
                      onPressed: () {},
                    ),
                    AppSlidableActionSpec(
                      icon: Icons.delete_outline_rounded,
                      label: 'Sil',
                      backgroundColor: Theme.of(
                        context,
                      ).colors.taskSwipeDeleteBackground,
                      onPressed: () {},
                    ),
                  ],
                  padding: EdgeInsets.zero,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
