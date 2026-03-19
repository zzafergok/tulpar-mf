import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_search_field.dart';
import '../../../../core/widgets/app_section_card.dart';
import '../../../../core/widgets/app_state_panel.dart';
import '../../../../core/widgets/async_view_state.dart';
import '../../../../core/widgets/async_view_state_builder.dart';
import '../../domain/entities/sample_item.dart';
import '../notifiers/sample_items_controller.dart';
import '../notifiers/sample_items_search_query.dart';
import '../providers/sample_items_view_state.dart';
import '../widgets/sample_items_list.dart';

class SampleItemsScreen extends ConsumerWidget {
  const SampleItemsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context)!;
    final viewState = ref.watch(sampleItemsViewStateProvider);
    final query = ref.watch(sampleItemsSearchQueryProvider);
    final resultsLabel = viewState is AsyncViewStateData<List<SampleItem>>
        ? localizations.sampleItemsResultsLabel(viewState.data.length)
        : localizations.pullToRefresh;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.md),
        Text(
          localizations.sampleItemsCollectionTitle,
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            localizations.sampleItemsCollectionEyebrow,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          localizations.sampleItemsExploreLabel,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        AppSectionCard(
          child: AppSearchField(
            value: query,
            hintText: localizations.sampleItemsSearchHint,
            onChanged: ref.read(sampleItemsSearchQueryProvider.notifier).update,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(resultsLabel, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: RefreshIndicator(
            onRefresh: ref.read(sampleItemsControllerProvider.notifier).refresh,
            child: AsyncViewStateBuilder(
              state: viewState,
              dataBuilder: (items) => SampleItemsList(items: items),
              emptyBuilder: (context) => ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  AppStatePanel(
                    title: localizations.sampleItemsEmptyTitle,
                    message: localizations.sampleItemsEmptyMessage,
                    icon: Icons.inbox_outlined,
                  ),
                ],
              ),
              errorBuilder: (context, error) => ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  AppStatePanel(
                    title: localizations.sampleItemsErrorTitle,
                    message: localizations.sampleItemsErrorMessage,
                    icon: Icons.error_outline,
                    action: FilledButton(
                      onPressed: ref
                          .read(sampleItemsControllerProvider.notifier)
                          .refresh,
                      child: Text(localizations.retry),
                    ),
                  ),
                ],
              ),
              loadingBuilder: (context) => const _LoadingCollection(),
            ),
          ),
        ),
      ],
    );
  }
}

class _LoadingCollection extends StatelessWidget {
  const _LoadingCollection();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
      children: const [
        _SkeletonArticle(),
        SizedBox(height: AppSpacing.xl),
        _SkeletonArticle(reverse: true),
        SizedBox(height: AppSpacing.xl),
        _SkeletonSuggestionStrip(),
      ],
    );
  }
}

class _SkeletonArticle extends StatelessWidget {
  const _SkeletonArticle({this.reverse = false});

  final bool reverse;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = constraints.maxWidth >= 860;
        final image = Expanded(
          flex: 5,
          child: Container(
            height: horizontal ? 360 : 280,
            decoration: BoxDecoration(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        );
        final copy = Expanded(
          flex: 7,
          child: Padding(
            padding: EdgeInsets.only(
              left: horizontal && !reverse ? AppSpacing.xl : 0,
              right: horizontal && reverse ? AppSpacing.xl : 0,
              top: horizontal ? 0 : AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: reverse
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                _SkeletonLine(width: 160),
                const SizedBox(height: AppSpacing.lg),
                const _SkeletonLine(width: 260, height: 28),
                const SizedBox(height: AppSpacing.sm),
                const _SkeletonLine(width: 220),
                const SizedBox(height: AppSpacing.xs),
                const _SkeletonLine(width: 180),
              ],
            ),
          ),
        );

        if (horizontal) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: reverse ? [copy, image] : [image, copy],
          );
        }

        return Column(children: [image, copy]);
      },
    );
  }
}

class _SkeletonSuggestionStrip extends StatelessWidget {
  const _SkeletonSuggestionStrip();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.sampleItemsSuggestedLabel,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: const [
            Expanded(child: _SkeletonSquare()),
            SizedBox(width: AppSpacing.md),
            Expanded(child: _SkeletonSquare()),
            SizedBox(width: AppSpacing.md),
            Expanded(child: _SkeletonSquare()),
          ],
        ),
      ],
    );
  }
}

class _SkeletonSquare extends StatelessWidget {
  const _SkeletonSquare();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      decoration: BoxDecoration(
        color: Theme.of(context).dividerColor.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}

class _SkeletonLine extends StatelessWidget {
  const _SkeletonLine({required this.width, this.height = 16});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).dividerColor.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}
