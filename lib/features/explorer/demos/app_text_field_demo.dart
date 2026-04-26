import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/widgets/index.dart';
import '../widgets/explorer_control_row.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// AppTextField varyantlarını ve canlı davranışını gösterir.
class AppTextFieldDemo extends StatefulWidget {
  const AppTextFieldDemo({super.key});

  @override
  State<AppTextFieldDemo> createState() => _AppTextFieldDemoState();
}

class _AppTextFieldDemoState extends State<AppTextFieldDemo> {
  String _label = 'Şifre';
  String _error = '';
  bool _enabled = true;
  bool _obscure = false;

  @override
  Widget build(BuildContext context) {
    return ExplorerDemoScaffold(
      title: 'AppTextField',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ExplorerSectionHeader(title: 'Variants'),
          const ExplorerDemoContainer(
            child: Column(
              children: [
                AppTextField(hintText: 'Default alan'),
                SizedBox(height: 12),
                AppTextField(label: 'Etiketli Alan', hintText: 'E-posta'),
                SizedBox(height: 12),
                AppTextField(errorText: 'Geçersiz değer', hintText: 'Error'),
                SizedBox(height: 12),
                AppTextField(
                  hintText: 'Leading icon',
                  leading: Icon(LucideIcons.search),
                ),
                SizedBox(height: 12),
                AppTextField(
                  hintText: 'Trailing icon',
                  trailing: Icon(LucideIcons.eyeOff),
                ),
                SizedBox(height: 12),
                AppTextField(
                  label: 'Multiline',
                  hintText: 'Notlarını yaz...',
                  minLines: 3,
                  maxLines: 4,
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'States'),
          const ExplorerDemoContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextField(hintText: 'Boş alan'),
                SizedBox(height: 12),
                AppTextField(value: 'Dolu içerik', hintText: 'Filled'),
                SizedBox(height: 12),
                Text('Focused state için alana dokunun.'),
                SizedBox(height: 12),
                AppTextField(errorText: 'Hata durumu', hintText: 'Error'),
                SizedBox(height: 12),
                AppTextField(
                  hintText: 'Disabled',
                  value: 'Düzenlenemez',
                  enabled: false,
                ),
              ],
            ),
          ),
          const ExplorerSectionHeader(title: 'Interactive'),
          ExplorerDemoContainer(
            child: Column(
              children: [
                AppTextField(
                  label: _label,
                  hintText: 'Canlı önizleme',
                  errorText: _error.isEmpty ? null : _error,
                  obscureText: _obscure,
                  enabled: _enabled,
                ),
                const SizedBox(height: 16),
                ExplorerControlRow(
                  label: 'Label',
                  control: SizedBox(
                    width: 180,
                    child: AppTextField(
                      value: _label,
                      onChanged: (value) => setState(() => _label = value),
                    ),
                  ),
                ),
                ExplorerControlRow(
                  label: 'Error',
                  control: SizedBox(
                    width: 180,
                    child: AppTextField(
                      value: _error,
                      onChanged: (value) => setState(() => _error = value),
                    ),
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
                  label: 'Obscure',
                  showDivider: false,
                  control: AppSwitch(
                    value: _obscure,
                    onChanged: (value) => setState(() => _obscure = value),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
