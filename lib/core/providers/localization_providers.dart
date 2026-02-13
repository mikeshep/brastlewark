import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:brastlewark/core/providers/storage_providers.dart';
import 'package:brastlewark/gen/l10n/app_localizations.dart';

/// Key for storing selected language code in SharedPreferences
const _languageCodeKey = 'selected_language_code';

/// Provider for getting the system locale
final systemLocaleProvider = Provider<Locale>((ref) {
  final systemLocale = WidgetsBinding.instance.platformDispatcher.locale;
  return systemLocale;
});

/// Provider for persisting and retrieving the user's locale preference
final savedLocaleProvider = FutureProvider<Locale>((ref) async {
  final prefs = ref.watch(sharedPreferencesProvider);
  final savedLanguageCode = prefs.getString(_languageCodeKey);

  // Si existe una preferencia guardada, usarla
  if (savedLanguageCode != null &&
      AppLocalizations.supportedLocales.any(
        (l) => l.languageCode == savedLanguageCode,
      )) {
    return Locale(savedLanguageCode);
  }

  // Usar el idioma del sistema si está soportado
  final systemLocale = ref.watch(systemLocaleProvider);
  if (AppLocalizations.supportedLocales.any(
    (l) => l.languageCode == systemLocale.languageCode,
  )) {
    return systemLocale;
  }

  // Por defecto, Inglés
  return const Locale('en');
});

/// Provider for initializing and persisting the locale notifier
final persistentLocaleProvider =
    NotifierProvider<PersistentLocaleNotifier, Locale>(
      PersistentLocaleNotifier.new,
    );

/// Notifier for managing the locale state with persistence
class PersistentLocaleNotifier extends Notifier<Locale> {
  static const _languageCodeKey = 'selected_language_code';

  @override
  Locale build() {
    // Obtener la preferencia guardada o el idioma del sistema
    final prefs = ref.read(sharedPreferencesProvider);
    final savedLanguageCode = prefs.getString(_languageCodeKey);

    if (savedLanguageCode != null &&
        AppLocalizations.supportedLocales.any(
          (l) => l.languageCode == savedLanguageCode,
        )) {
      return Locale(savedLanguageCode);
    }

    // Usar el idioma del sistema si está soportado
    final systemLocale = WidgetsBinding.instance.platformDispatcher.locale;
    if (AppLocalizations.supportedLocales.any(
      (l) => l.languageCode == systemLocale.languageCode,
    )) {
      return systemLocale;
    }

    // Por defecto, Inglés
    return const Locale('en');
  }

  /// Set a new locale and persist the choice
  Future<void> setLocale(Locale locale) async {
    if (AppLocalizations.supportedLocales.any(
      (l) => l.languageCode == locale.languageCode,
    )) {
      final prefs = ref.read(sharedPreferencesProvider);
      await prefs.setString(_languageCodeKey, locale.languageCode);
      state = locale;
    }
  }

  /// Reset to the system locale
  Future<void> resetToSystemLocale() async {
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.remove(_languageCodeKey);
    
    final systemLocale = WidgetsBinding.instance.platformDispatcher.locale;
    if (AppLocalizations.supportedLocales.any(
      (l) => l.languageCode == systemLocale.languageCode,
    )) {
      state = systemLocale;
    } else {
      state = const Locale('en');
    }
  }
}
