import 'package:flutter/material.dart';
import 'package:thread_explorer/l10n/app_localizations.dart';

import 'app/dependency_injection.dart';
import 'app/locale_scope.dart';
import 'core/constants/locale_constants.dart';
import 'core/utils/timeago_locale_setup.dart';
import 'presentation/screens/id_prompt_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  registerTimeagoLocales();
  runApp(const AppDependencyScope(child: ThreadExplorerApp()));
}

class ThreadExplorerApp extends StatefulWidget {
  const ThreadExplorerApp({super.key});

  @override
  State<ThreadExplorerApp> createState() => _ThreadExplorerAppState();
}

class _ThreadExplorerAppState extends State<ThreadExplorerApp> {
  Locale _locale = LocaleConstants.english;

  void _setLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return LocaleScope(
      locale: _locale,
      onLocaleChanged: _setLocale,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: _locale,
        onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange), useMaterial3: true),
        home: const IdPromptScreen(),
      ),
    );
  }
}
