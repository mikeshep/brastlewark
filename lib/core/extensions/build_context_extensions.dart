import 'package:flutter/material.dart';
import 'package:brastlewark/gen/l10n/app_localizations.dart';
import 'package:brastlewark/gen/l10n/app_localizations_en.dart';

extension AppLocalizationsExtension on BuildContext {
  /// Safely get AppLocalizations without null errors.
  /// Falls back to English if not found.
  AppLocalizations get l10n {
    final localizations = Localizations.of<AppLocalizations>(this, AppLocalizations);
    if (localizations == null) {
      // Return English as fallback
      return AppLocalizationsEn();
    }
    return localizations;
  }
}
