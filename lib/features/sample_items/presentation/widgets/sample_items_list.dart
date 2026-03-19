import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/sample_item.dart';
import 'sample_item_tile.dart';

class SampleItemsList extends StatelessWidget {
  const SampleItemsList({required this.items, super.key});

  final List<SampleItem> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.xxl),
      itemBuilder: (context, index) {
        return SampleItemTile(item: items[index], index: index);
      },
    );
  }
}
