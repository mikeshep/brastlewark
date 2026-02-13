import 'package:brastlewark/features/settings/presentation/widgets/settings_icon_box.dart';
import 'package:brastlewark/features/settings/presentation/widgets/settings_section_title.dart';
import 'package:flutter/material.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';

class AppearanceSection extends StatelessWidget {
  const AppearanceSection({
    super.key,
    required this.themeMode,
    required this.onThemeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SettingsSectionTitle(title: 'APPEARANCE'),
        const SizedBox(height: 8),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: const SettingsIconBox(icon: Icons.color_lens),
            title: const Text('Theme Mode'),
            trailing: DropdownButton<ThemeMode>(
              value: themeMode,
              underline: const SizedBox.shrink(),
              items: [
                DropdownMenuItem(
                    value: ThemeMode.system, child: Text(context.l10n.systemMode)),
                DropdownMenuItem(
                    value: ThemeMode.light, child: Text(context.l10n.lightMode)),
                DropdownMenuItem(
                    value: ThemeMode.dark, child: Text(context.l10n.darkMode)),
              ],
              onChanged: (v) {
                if (v != null) onThemeChanged(v);
              },
            ),
          ),
        ),
      ],
    );
  }
}
