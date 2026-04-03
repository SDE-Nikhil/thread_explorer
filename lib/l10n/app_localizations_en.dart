// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'HN Thread Explorer';

  @override
  String threadScreenTitle(int itemId) {
    return 'HN Thread Explorer (Story ID: $itemId)';
  }

  @override
  String promptIntro(int defaultId, int exampleId) {
    return 'Enter a numeric item id (story or comment) or type a search like on Hacker News. Try $defaultId for a large story thread or $exampleId for a comment-rooted thread.';
  }

  @override
  String get fieldItemIdLabel => 'Search or item ID';

  @override
  String searchResultsTitle(String query) {
    return 'Results: \"$query\"';
  }

  @override
  String get searchNoResults => 'No stories or comments matched.';

  @override
  String get searchCouldNotLoad => 'Could not load search results.';

  @override
  String get validationEnterId => 'Enter an id';

  @override
  String get validationPositiveInteger => 'Enter a positive integer';

  @override
  String get openThread => 'Open thread';

  @override
  String get errorCouldNotLoad => 'Could not load thread';

  @override
  String get retry => 'Retry';

  @override
  String get noCommentsInThread => 'No comments in this thread.';

  @override
  String get topLevelComment => 'Top-level comment';

  @override
  String get directReplyPrefix => 'Direct reply to ';

  @override
  String get parentCommentFallback => 'parent comment';

  @override
  String get deletedLabel => '[deleted]';

  @override
  String get tooltipExpandReplies => 'Expand replies';

  @override
  String get tooltipCollapseReplies => 'Collapse replies';

  @override
  String get tooltipNoNestedReplies => 'No nested replies';

  @override
  String depthLabel(int depth) {
    return 'Depth $depth';
  }

  @override
  String nestedRepliesHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nested replies hidden — tap to show',
      one: '$count nested reply hidden — tap to show',
    );
    return '$_temp0';
  }

  @override
  String directRepliesBelow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count direct replies below — tap row to hide',
      one: '$count direct reply below — tap row to hide',
    );
    return '$_temp0';
  }

  @override
  String get languageMenu => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageHindi => 'हिन्दी';
}
