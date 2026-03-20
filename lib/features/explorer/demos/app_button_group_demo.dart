import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppButtonGroup eksen kombinasyonlarını ve durumlarını canlı biçimde gösterir.
///
/// Tekli/çoklu seçim ile yapışık/ayrık düzen kombinasyonları aynı demo içinde
/// etkileşimli olarak test edilir.
class AppButtonGroupDemo extends StatefulWidget {
  const AppButtonGroupDemo({super.key});

  @override
  State<AppButtonGroupDemo> createState() => _AppButtonGroupDemoState();
}

class _AppButtonGroupDemoState extends State<AppButtonGroupDemo> {
  Set<String> _segmented = {'Haftalık'};
  Set<int> _formats = {0, 2};
  Set<String> _singleChips = {'Geliştirme'};
  Set<String> _days = {'Pzt', 'Çar', 'Cum'};
  bool _interactiveSingle = true;
  bool _interactiveJoined = true;
  bool _interactiveEnabled = true;
  Set<int> _interactiveSelection = {0};

  @override
  Widget build(BuildContext context) {
    final selectedFormatCount = _formats.length;
    final selectedDays = _days.toList(growable: false)
      ..sort((left, right) => _weekdayOrder(left).compareTo(_weekdayOrder(right)));

    return ExplorerDemoScaffold(
      title: 'AppButtonGroup',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(
            title: 'Segmented Control (Single + Joined)',
          ),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppButtonGroup<String>(
                  items: const [
                    AppButtonGroupItem(value: 'Günlük', label: 'Günlük'),
                    AppButtonGroupItem(value: 'Haftalık', label: 'Haftalık'),
                    AppButtonGroupItem(value: 'Aylık', label: 'Aylık'),
                  ],
                  selectedValues: _segmented,
                  onSelectionChanged: (values) =>
                      setState(() => _segmented = values),
                ),
                const SizedBox(height: 12),
                Text('Seçili: ${_segmented.first}'),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Toggle Group (Multiple + Joined)'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppButtonGroup<int>(
                  items: const [
                    AppButtonGroupItem(value: 0, icon: Icons.format_bold_rounded),
                    AppButtonGroupItem(
                      value: 1,
                      icon: Icons.format_italic_rounded,
                    ),
                    AppButtonGroupItem(
                      value: 2,
                      icon: Icons.format_underlined_rounded,
                    ),
                    AppButtonGroupItem(
                      value: 3,
                      icon: Icons.strikethrough_s_rounded,
                    ),
                  ],
                  selectionMode: AppButtonGroupSelectionMode.multiple,
                  selectedValues: _formats,
                  onSelectionChanged: (values) =>
                      setState(() => _formats = values),
                ),
                const SizedBox(height: 12),
                Text('$selectedFormatCount format aktif'),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Chip Group (Single + Separated)'),
          ExplorerDemoContainer(
            child: SizedBox(
              width: 280,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppButtonGroup<String>(
                    items: const [
                      AppButtonGroupItem(value: 'Tasarım', label: 'Tasarım'),
                      AppButtonGroupItem(
                        value: 'Geliştirme',
                        label: 'Geliştirme',
                      ),
                      AppButtonGroupItem(value: 'Test', label: 'Test'),
                      AppButtonGroupItem(value: 'Analiz', label: 'Analiz'),
                      AppButtonGroupItem(value: 'Yönetim', label: 'Yönetim'),
                    ],
                    layout: AppButtonGroupLayout.separated,
                    selectedValues: _singleChips,
                    onSelectionChanged: (values) =>
                        setState(() => _singleChips = values),
                  ),
                ],
              ),
            ),
          ),
          const ExplorerSectionHeader(
            title: 'Multi-Select Chips (Multiple + Separated)',
          ),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppButtonGroup<String>(
                  items: const [
                    AppButtonGroupItem(value: 'Pzt', label: 'Pzt'),
                    AppButtonGroupItem(value: 'Sal', label: 'Sal'),
                    AppButtonGroupItem(value: 'Çar', label: 'Çar'),
                    AppButtonGroupItem(value: 'Per', label: 'Per'),
                    AppButtonGroupItem(value: 'Cum', label: 'Cum'),
                    AppButtonGroupItem(value: 'Cmt', label: 'Cmt'),
                  ],
                  layout: AppButtonGroupLayout.separated,
                  selectionMode: AppButtonGroupSelectionMode.multiple,
                  selectedValues: _days,
                  onSelectionChanged: (values) => setState(() => _days = values),
                ),
                const SizedBox(height: 12),
                Text(
                  '${_days.length} gün seçili: ${selectedDays.join(', ')}',
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'States'),
          ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _StateRow(
                  label: 'Normal',
                  child: AppButtonGroup<int>(
                    items: const [
                      AppButtonGroupItem(value: 1, label: 'A'),
                      AppButtonGroupItem(value: 2, label: 'B'),
                      AppButtonGroupItem(value: 3, label: 'C'),
                    ],
                    selectedValues: const {2},
                    onSelectionChanged: (_) {},
                  ),
                ),
                const SizedBox(height: 16),
                _StateRow(
                  label: 'Orta Eleman Disabled',
                  child: AppButtonGroup<int>(
                    items: const [
                      AppButtonGroupItem(value: 1, label: 'A'),
                      AppButtonGroupItem(value: 2, label: 'B', enabled: false),
                      AppButtonGroupItem(value: 3, label: 'C'),
                    ],
                    selectedValues: const {1},
                    onSelectionChanged: (_) {},
                  ),
                ),
                const SizedBox(height: 16),
                _StateRow(
                  label: 'Grup Disabled',
                  child: AppButtonGroup<int>(
                    items: const [
                      AppButtonGroupItem(value: 1, label: 'A'),
                      AppButtonGroupItem(value: 2, label: 'B'),
                      AppButtonGroupItem(value: 3, label: 'C'),
                    ],
                    selectedValues: const {3},
                    enabled: false,
                    onSelectionChanged: (_) {},
                  ),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive Controls'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppButtonGroup<int>(
                  items: const [
                    AppButtonGroupItem(value: 0, label: 'Alpha'),
                    AppButtonGroupItem(
                      value: 1,
                      label: 'Beta',
                      icon: Icons.bolt_rounded,
                    ),
                    AppButtonGroupItem(value: 2, label: 'Gamma'),
                  ],
                  selectionMode: _interactiveSingle
                      ? AppButtonGroupSelectionMode.single
                      : AppButtonGroupSelectionMode.multiple,
                  layout: _interactiveJoined
                      ? AppButtonGroupLayout.joined
                      : AppButtonGroupLayout.separated,
                  enabled: _interactiveEnabled,
                  selectedValues: _interactiveSelection,
                  onSelectionChanged: (values) =>
                      setState(() => _interactiveSelection = values),
                ),
                const SizedBox(height: 16),
                ExplorerControlRow(
                  label: _interactiveSingle ? 'Tek Seçim' : 'Çoklu Seçim',
                  control: AppSwitch(
                    value: !_interactiveSingle,
                    onChanged: (value) {
                      setState(() {
                        _interactiveSingle = !value;
                        if (_interactiveSingle &&
                            _interactiveSelection.length > 1) {
                          _interactiveSelection = {
                            _interactiveSelection.first,
                          };
                        }
                      });
                    },
                  ),
                ),
                ExplorerControlRow(
                  label: _interactiveJoined ? 'Yapışık' : 'Ayrık',
                  control: AppSwitch(
                    value: !_interactiveJoined,
                    onChanged: (value) =>
                        setState(() => _interactiveJoined = !value),
                  ),
                ),
                ExplorerControlRow(
                  label: _interactiveEnabled ? 'Aktif' : 'Devre Dışı',
                  showDivider: false,
                  control: AppSwitch(
                    value: _interactiveEnabled,
                    onChanged: (value) =>
                        setState(() => _interactiveEnabled = value),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  int _weekdayOrder(String day) {
    const order = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
    return order.indexOf(day);
  }
}

class _StateRow extends StatelessWidget {
  const _StateRow({
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
