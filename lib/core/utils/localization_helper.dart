import 'package:flutter/material.dart';
import '../localization/app_localizations.dart';

extension LocalizationHelper on BuildContext {
  String tr(String key) {
    return AppLocalizations.getString(this, key);
  }
}