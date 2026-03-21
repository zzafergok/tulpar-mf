import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppActionSheet içindeki contextual aksiyonları gösterir.
class AppActionSheetDemo extends StatelessWidget {
  const AppActionSheetDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppActionSheet',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Open'),
          AppButton.primary(
            isFullWidth: true,
            onPressed: () {
              AppActionSheet.show(
                context,
                title: 'Dosya Aksiyonları',
                message: 'Bu öğe için yapılabilecek işlemleri seçin.',
                actions: [
                  AppAction(
                    label: 'Aç',
                    icon: Icons.open_in_new_rounded,
                    onTap: () {},
                  ),
                  AppAction(
                    label: 'Paylaş',
                    icon: Icons.share_outlined,
                    onTap: () {},
                  ),
                  AppAction(
                    label: 'Yinelenemez',
                    icon: Icons.block_rounded,
                    isEnabled: false,
                    onTap: () {},
                  ),
                  AppAction(
                    label: 'Sil',
                    icon: Icons.delete_outline_rounded,
                    isDestructive: true,
                    onTap: () {},
                  ),
                ],
              );
            },
            child: const Text('Show Action Sheet'),
          ),
        ],
      ),
    );
  }
}
