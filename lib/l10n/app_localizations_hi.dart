// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'HN थ्रेड एक्सप्लोरर';

  @override
  String threadScreenTitle(int itemId) {
    return 'HN थ्रेड एक्सप्लोरर (स्टोरी ID: $itemId)';
  }

  @override
  String promptIntro(int defaultId, int exampleId) {
    return 'संख्यात्मक आइटम id (स्टोरी या कमेंट) दर्ज करें या Hacker News जैसा खोज टेक्स्ट। बड़े स्टोरी थ्रेड के लिए $defaultId या कमेंट-रूट थ्रेड के लिए $exampleId आज़माएँ।';
  }

  @override
  String get fieldItemIdLabel => 'खोज या आइटम ID';

  @override
  String searchResultsTitle(String query) {
    return 'परिणाम: \"$query\"';
  }

  @override
  String get searchNoResults => 'कोई स्टोरी या कमेंट मेल नहीं खाता।';

  @override
  String get searchCouldNotLoad => 'खोज परिणाम लोड नहीं हो सके।';

  @override
  String get validationEnterId => 'कृपया id दर्ज करें';

  @override
  String get validationPositiveInteger => 'धनात्मक पूर्णांक दर्ज करें';

  @override
  String get openThread => 'थ्रेड खोलें';

  @override
  String get errorCouldNotLoad => 'थ्रेड लोड नहीं हो सका';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get noCommentsInThread => 'इस थ्रेड में कोई कमेंट नहीं।';

  @override
  String get topLevelComment => 'शीर्ष-स्तर का कमेंट';

  @override
  String get directReplyPrefix => 'इसको सीधा जवाब: ';

  @override
  String get parentCommentFallback => 'मूल कमेंट';

  @override
  String get deletedLabel => '[हटाया गया]';

  @override
  String get tooltipExpandReplies => 'जवाब दिखाएँ';

  @override
  String get tooltipCollapseReplies => 'जवाब छिपाएँ';

  @override
  String get tooltipNoNestedReplies => 'कोई नेस्टेड जवाब नहीं';

  @override
  String depthLabel(int depth) {
    return 'गहराई $depth';
  }

  @override
  String nestedRepliesHidden(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नेस्टेड जवाब छिपे — दिखाने के लिए टैप करें',
      one: '$count नेस्टेड जवाब छिपा — दिखाने के लिए टैप करें',
    );
    return '$_temp0';
  }

  @override
  String directRepliesBelow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सीधे जवाब नीचे — छिपाने के लिए पंक्ति टैप करें',
      one: '$count सीधा जवाब नीचे — छिपाने के लिए पंक्ति टैप करें',
    );
    return '$_temp0';
  }

  @override
  String get languageMenu => 'भाषा';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageHindi => 'हिन्दी';
}
