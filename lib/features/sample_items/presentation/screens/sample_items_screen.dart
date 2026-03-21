import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/index.dart';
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

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.md),
              Text(
                localizations.sampleItemsCollectionTitle,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: 48,
                  height: 0.9,
                  fontWeight: FontWeight.w800,
                ),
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
              AppCard(
                child: AppTextField.search(
                  value: query,
                  hintText: localizations.sampleItemsSearchHint,
                  onChanged: ref
                      .read(sampleItemsSearchQueryProvider.notifier)
                      .update,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(resultsLabel, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: ref
                      .read(sampleItemsControllerProvider.notifier)
                      .refresh,
                  child: AsyncViewStateBuilder(
                    state: viewState,
                    dataBuilder: (items) => Column(
                      children: [
                        Expanded(child: SampleItemsList(items: items)),
                        const _SuggestedSection(),
                      ],
                    ),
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
          ),
        ),
      ),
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
        final image = Container(
          height: horizontal ? 300 : 200,
          decoration: BoxDecoration(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          ),
        );
        final copy = Padding(
          padding: EdgeInsets.only(
            left: horizontal && !reverse ? AppSpacing.xl : 0,
            right: horizontal && reverse ? AppSpacing.xl : 0,
            top: horizontal ? 0 : AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: reverse
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: const [
              _SkeletonLine(width: 120),
              SizedBox(height: AppSpacing.lg),
              _SkeletonLine(width: 240, height: 32),
              SizedBox(height: AppSpacing.sm),
              _SkeletonLine(width: 200),
              SizedBox(height: AppSpacing.xs),
              _SkeletonLine(width: 160),
            ],
          ),
        );

        if (horizontal) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: reverse
                ? [
                    Expanded(flex: 7, child: copy),
                    Expanded(flex: 10, child: image),
                  ]
                : [
                    Expanded(flex: 10, child: image),
                    Expanded(flex: 7, child: copy),
                  ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [image, copy],
        );
      },
    );
  }
}

class _SuggestedSection extends StatelessWidget {
  const _SuggestedSection();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.sampleItemsSuggestedLabel,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                _SuggestedSquare(
                  imageAsset: 'assets/design/sample_item_one.jpg',
                ),
                SizedBox(width: AppSpacing.md),
                _SuggestedSquare(
                  imageAsset: 'assets/design/sample_item_two.jpg',
                ),
                SizedBox(width: AppSpacing.md),
                _SuggestedSquare(
                  imageAsset: 'assets/design/sample_item_one.jpg',
                ),
                SizedBox(width: AppSpacing.md),
                _SuggestedSquare(
                  imageAsset: 'assets/design/sample_item_two.jpg',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestedSquare extends StatelessWidget {
  const _SuggestedSquare({required this.imageAsset});

  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    final isTest =
        kDebugMode && Platform.environment.containsKey('FLUTTER_TEST');

    return Container(
      width: 140,
      height: 140,
      decoration: BoxDecoration(
        color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ColorFiltered(
          colorFilter: const ColorFilter.matrix([
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0,
            0,
            0,
            1,
            0,
          ]),
          child: isTest
              ? const Center(child: Icon(Icons.image_outlined))
              : Image.asset(
                  imageAsset,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Center(
                    child: Icon(
                      Icons.image_outlined,
                      color: Theme.of(
                        context,
                      ).dividerColor.withValues(alpha: 0.2),
                    ),
                  ),
                ),
        ),
      ),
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
        const Row(
          children: [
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
