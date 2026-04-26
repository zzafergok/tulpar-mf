import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppButton varyantlarını ve canlı kontrol yüzeyini gösterir.
class AppButtonDemo extends StatefulWidget {
  const AppButtonDemo({super.key});

  @override
  State<AppButtonDemo> createState() => _AppButtonDemoState();
}

class _AppButtonDemoState extends State<AppButtonDemo> {
  String _label = 'Kaydet';
  String _variant = 'primary';
  bool _isLoading = false;
  bool _enabled = true;
  bool _fullWidth = false;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppButton',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          ExplorerDemoContainer(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                AppButton.primary(
                  onPressed: () {},
                  child: const Text('Primary'),
                ),
                AppButton.secondary(
                  onPressed: () {},
                  child: const Text('Secondary'),
                ),
                AppButton.ghost(onPressed: () {}, child: const Text('Ghost')),
                AppButton.icon(
                  onPressed: () {},
                  leading: const Icon(LucideIcons.plus),
                  child: const Text('Icon'),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'States'),
          ExplorerDemoContainer(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                AppButton.primary(
                  onPressed: () {},
                  child: const Text('Normal'),
                ),
                AppButton.primary(
                  onPressed: () {},
                  isLoading: true,
                  child: const Text('Loading'),
                ),
                const AppButton.primary(
                  onPressed: null,
                  child: Text('Disabled'),
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                Center(child: _buildInteractiveButton()),
                const SizedBox(height: 16),
                ExplorerControlRow(
                  label: 'Etiket',
                  control: SizedBox(
                    width: 180,
                    child: AppTextField(
                      value: _label,
                      onChanged: (value) => setState(() => _label = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Varyant',
                  control: SizedBox(
                    width: 220,
                    child: AppRadioGroup(
                      direction: Axis.horizontal,
                      options: const [
                        AppRadioOption(label: 'Primary', value: 'primary'),
                        AppRadioOption(label: 'Secondary', value: 'secondary'),
                        AppRadioOption(label: 'Ghost', value: 'ghost'),
                      ],
                      groupValue: _variant,
                      onChanged: (value) =>
                          setState(() => _variant = value as String),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Loading',
                  control: AppSwitch(
                    value: _isLoading,
                    onChanged: (value) => setState(() => _isLoading = value),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Enabled',
                  control: AppSwitch(
                    value: _enabled,
                    onChanged: (value) => setState(() => _enabled = value),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Full Width',
                  showDivider: false,
                  control: AppSwitch(
                    value: _fullWidth,
                    onChanged: (value) => setState(() => _fullWidth = value),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveButton() {
    final onPressed = _enabled ? () {} : null;
    final label = _label.isEmpty ? 'Buton' : _label;

    return switch (_variant) {
      'secondary' => AppButton.secondary(
        onPressed: onPressed,
        isLoading: _isLoading,
        isFullWidth: _fullWidth,
        child: Text(label),
      ),
      'ghost' => AppButton.ghost(
        onPressed: onPressed,
        isLoading: _isLoading,
        isFullWidth: _fullWidth,
        child: Text(label),
      ),
      _ => AppButton.primary(
        onPressed: onPressed,
        isLoading: _isLoading,
        isFullWidth: _fullWidth,
        child: Text(label),
      ),
    };
  }
}
