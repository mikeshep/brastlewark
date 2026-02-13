import 'package:brastlewark/features/settings/presentation/widgets/settings_icon_box.dart';
import 'package:brastlewark/features/settings/presentation/widgets/settings_section_title.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class InformationSection extends StatelessWidget {
  const InformationSection({super.key});

  Future<String> _appVersion() async {
    final info = await PackageInfo.fromPlatform();
    return '${info.version} (Build ${info.buildNumber})';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SettingsSectionTitle(title: 'INFORMATION'),
        const SizedBox(height: 8),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              ListTile(
                leading: const SettingsIconBox(icon: Icons.folder),
                title: const Text('Data Source'),
                trailing: const Text('Registry API', style: TextStyle(color: Colors.grey)),
                onTap: () {},
              ),
              const Divider(height: 1),
              FutureBuilder<String>(
                future: _appVersion(),
                builder: (context, snap) {
                  final ver = snap.data ?? 'v1.0.0 (Build 1)';
                  return ListTile(
                    leading: const SettingsIconBox(icon: Icons.info),
                    title: const Text('App Version'),
                    trailing: Text(ver, style: const TextStyle(fontFamily: 'monospace')),
                    onTap: () {},
                  );
                },
              ),
              const Divider(height: 1),
              ListTile(
                leading: const SettingsIconBox(icon: Icons.article),
                title: const Text('Licenses'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showLicensePage(context: context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
