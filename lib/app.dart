

import 'package:brastlewark/core/constants/app_constants.dart';
import 'package:brastlewark/core/providers/localization_providers.dart';
import 'package:brastlewark/core/providers/theme_provider.dart';
import 'package:brastlewark/core/router/app_router.dart';
import 'package:brastlewark/core/theme/app_theme.dart';
import 'package:brastlewark/l10n/app_localizations_delegate.dart';
import 'package:brastlewark/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(persistentLocaleProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,

      builder: (context, child) {
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
