import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('hi'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'HN Thread Explorer'**
  String get appTitle;

  /// No description provided for @threadScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'HN Thread Explorer (Story ID: {itemId})'**
  String threadScreenTitle(int itemId);

  /// No description provided for @promptIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter a numeric item id (story or comment) or type a search like on Hacker News. Try {defaultId} for a large story thread or {exampleId} for a comment-rooted thread.'**
  String promptIntro(int defaultId, int exampleId);

  /// No description provided for @fieldItemIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Search or item ID'**
  String get fieldItemIdLabel;

  /// No description provided for @searchResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Results: \"{query}\"'**
  String searchResultsTitle(String query);

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No stories or comments matched.'**
  String get searchNoResults;

  /// No description provided for @searchCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load search results.'**
  String get searchCouldNotLoad;

  /// No description provided for @validationEnterId.
  ///
  /// In en, this message translates to:
  /// **'Enter an id'**
  String get validationEnterId;

  /// No description provided for @validationPositiveInteger.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive integer'**
  String get validationPositiveInteger;

  /// No description provided for @openThread.
  ///
  /// In en, this message translates to:
  /// **'Open thread'**
  String get openThread;

  /// No description provided for @errorCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load thread'**
  String get errorCouldNotLoad;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noCommentsInThread.
  ///
  /// In en, this message translates to:
  /// **'No comments in this thread.'**
  String get noCommentsInThread;

  /// No description provided for @topLevelComment.
  ///
  /// In en, this message translates to:
  /// **'Top-level comment'**
  String get topLevelComment;

  /// No description provided for @directReplyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Direct reply to '**
  String get directReplyPrefix;

  /// No description provided for @parentCommentFallback.
  ///
  /// In en, this message translates to:
  /// **'parent comment'**
  String get parentCommentFallback;

  /// No description provided for @deletedLabel.
  ///
  /// In en, this message translates to:
  /// **'[deleted]'**
  String get deletedLabel;

  /// No description provided for @tooltipExpandReplies.
  ///
  /// In en, this message translates to:
  /// **'Expand replies'**
  String get tooltipExpandReplies;

  /// No description provided for @tooltipCollapseReplies.
  ///
  /// In en, this message translates to:
  /// **'Collapse replies'**
  String get tooltipCollapseReplies;

  /// No description provided for @tooltipNoNestedReplies.
  ///
  /// In en, this message translates to:
  /// **'No nested replies'**
  String get tooltipNoNestedReplies;

  /// No description provided for @depthLabel.
  ///
  /// In en, this message translates to:
  /// **'Depth {depth}'**
  String depthLabel(int depth);

  /// No description provided for @nestedRepliesHidden.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} nested reply hidden — tap to show} other{{count} nested replies hidden — tap to show}}'**
  String nestedRepliesHidden(int count);

  /// No description provided for @directRepliesBelow.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} direct reply below — tap row to hide} other{{count} direct replies below — tap row to hide}}'**
  String directRepliesBelow(int count);

  /// No description provided for @languageMenu.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageMenu;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
