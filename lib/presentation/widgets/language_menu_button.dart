import 'package:flutter/material.dart';
import 'package:thread_explorer/l10n/app_localizations.dart';

import '../../app/locale_scope.dart';
import '../../core/constants/locale_constants.dart';

/// Switches [MaterialApp.locale] via [LocaleScope].
class LanguageMenuButton extends StatelessWidget {
  const LanguageMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scope = LocaleScope.of(context);

    return PopupMenuButton<Locale>(
      tooltip: l10n.languageMenu,
      icon: const Icon(Icons.language_outlined),
      onSelected: scope.onLocaleChanged,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: LocaleConstants.english,
          child: Text(l10n.languageEnglish),
        ),
        PopupMenuItem(
          value: LocaleConstants.spanish,
          child: Text(l10n.languageSpanish),
        ),
        PopupMenuItem(
          value: LocaleConstants.hindi,
          child: Text(l10n.languageHindi),
        ),
      ],
    );
  }
}
