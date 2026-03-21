import 'package:flutter/material.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';

/// Showcase screen. Uses static/local data intentionally.
/// To connect to a real data source, follow the sample_items feature pattern:
/// provider → use case → repository → data source.
class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  Future<void> _simulateLoading() async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      appBar: AppAppBar(
        title: const AppTextField.search(hintText: 'Search for "Design"...'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.s6,
              vertical: spacing.s2,
            ),
            child: Row(
              children: [
                Text(
                  '142 results',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.sort, size: 18, color: tokens.accentPrimary),
                  label: Text(
                    'Sort',
                    style: TextStyle(
                      color: tokens.accentPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: _isLoading
          ? ListView.builder(
              itemCount: 6,
              itemBuilder: (context, index) => const AppSkeletonListTile(),
            )
          : ListView.separated(
              padding: EdgeInsets.symmetric(vertical: spacing.s4),
              itemCount: 10,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: tokens.borderDefault,
                indent: spacing.s6,
              ),
              itemBuilder: (context, index) {
                return AppListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: tokens.bgTertiary,
                      borderRadius: BorderRadius.circular(spacing.radiusSm),
                    ),
                    child: Icon(
                      Icons.insert_drive_file_outlined,
                      color: tokens.textSecondary,
                      size: 20,
                    ),
                  ),
                  title: Text('Search Result Item ${index + 1}'),
                  subtitle: Text('Category • 2026 Template'),
                  onTap: () {},
                );
              },
            ),
    );
  }
}
