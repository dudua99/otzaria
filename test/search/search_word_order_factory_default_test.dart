import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/search/in_book_search_settings.dart';
import 'package:otzaria/search/models/search_configuration.dart';
import 'package:otzaria/search/search_defaults.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';

import '../test_helpers/memory_cache_provider.dart';

/// issue #7284: "שמור על סדר המילים המקורי" כבוי בברירת המחדל של התוכנה
/// לחיפוש בספרייה — למי שלא שמר ברירת מחדל אישית. מי ששמר, ממשיך לקבל את
/// מה ששמר. החיפוש בתוך ספר לא משתנה.
///
/// הקובץ לא נוגע בשכבת הסשן לפני הבדיקות, כדי לבדוק פרופיל חדש באמת.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  SearchingTab newSearch(SearchMode mode) {
    final tab = SearchingTab.newSearch(
      'חיפוש: בראשית ברא',
      'בראשית ברא',
      mode: mode,
    );
    addTearDown(tab.dispose);
    return tab;
  }

  test('פרופיל חדש: חיפוש רגיל ומתקדם נפתחים בלי "שמור על סדר המילים"', () {
    expect(SearchDefaults.loadAnyOrderDefault(), isTrue);
    expect(SearchDefaults.initialAnyOrderForNewSearch(), isTrue);
    for (final mode in [SearchMode.exact, SearchMode.advanced]) {
      final config = newSearch(mode).searchBloc.state.configuration;
      expect(config.anyOrder, isTrue, reason: mode.name);
      expect(config.appliesAnyOrder(query: 'בראשית ברא'), isTrue);
    }
  });

  test('פרופיל חדש: החיפוש בתוך ספר נשאר לפי הסדר (חיפוש מקומי בהקלדה)', () {
    expect(
      SearchDefaults.loadAnyOrderDefault(scope: SearchDefaultsScope.inBook),
      isFalse,
    );
    expect(InBookSearchSettings.savedDefaults().matchPolicy.anyOrder, isFalse);
  });

  test('ברירת מחדל אישית שנשמרה (סדר מקורי) נשמרת', () async {
    await Settings.setValue<bool>('key-search-default-any-order', false);
    expect(SearchDefaults.loadAnyOrderDefault(), isFalse);
    expect(
      SearchDefaults.loadAnyOrderDefault(scope: SearchDefaultsScope.inBook),
      isFalse,
    );
  });
}
