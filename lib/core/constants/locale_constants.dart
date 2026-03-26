import 'package:flutter/material.dart';

/// Locales shipped with ARB files under [lib/l10n].
abstract final class LocaleConstants {
  static const Locale english = Locale('en');
  static const Locale spanish = Locale('es');
  static const Locale hindi = Locale('hi');

  static const List<Locale> supported = [english, spanish, hindi];
}
