import 'package:brastlewark/core/providers/storage_providers.dart';
import 'package:brastlewark/core/providers/theme_provider.dart';
import 'package:brastlewark/features/settings/presentation/widgets/appearance_section.dart';
import 'package:brastlewark/features/settings/presentation/widgets/information_section.dart';
import 'package:brastlewark/features/settings/presentation/widgets/settings_footer.dart';
import 'package:brastlewark/features/settings/presentation/widgets/settings_header.dart';
import 'package:brastlewark/features/settings/presentation/widgets/settings_reset_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/core/extensions/build_context_extensions.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.settings)),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        children: [
          const SettingsHeader(),
          const SizedBox(height: 20),
          AppearanceSection(
            themeMode: themeMode,
            onThemeChanged: (mode) => ref.read(themeModeProvider.notifier).set(mode),
          ),
          const SizedBox(height: 18),
          const InformationSection(),
          const SizedBox(height: 22),
          SettingsResetButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              final prefs = ref.read(sharedPreferencesProvider);
              await prefs.clear();
              await ref.read(themeModeProvider.notifier).set(ThemeMode.system);
              messenger.showSnackBar(const SnackBar(content: Text('All app data reset')));
            },
          ),
          const SizedBox(height: 28),
          const SettingsFooter(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
