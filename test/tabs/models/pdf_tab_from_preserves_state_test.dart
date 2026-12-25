import 'package:flutter/widgets.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/tabs/models/external_book_matches.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/tab.dart';

import '../../helpers/memory_settings_cache.dart';

/// `OpenedTab.from` (מסלול השכפול) ו-`toJson`/`fromJson` משמרים את עמודי
/// ההתאמה מחיפוש חיצוני. המפרשים הפעילים, התקריב ומצב הפריסה נבדקים
/// בשכפול ובשחזור ב-reading_snapshot_test.dart.
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
  });

  group('externalMatches', () {
    PdfBookTab withMatches() {
      final tab = PdfBookTab(
        book: PdfBook(title: 'ספר PDF', path: 'a.pdf'),
        pageNumber: 1,
        externalMatches: ExternalBookMatches(
          pages: const [3, 8, 12],
          matchedTerms: const ['אברהם'],
          query: 'אברהם',
        ),
      );
      return tab;
    }

    test('OpenedTab.from משמר את עמודי ההתאמה', () {
      final tab = withMatches();
      final copy = OpenedTab.from(tab) as PdfBookTab;

      expect(copy.externalMatches.value?.pages, const [3, 8, 12]);
      expect(copy.externalMatches.value?.query, 'אברהם');
    });

    test('toJson -> fromJson משמר (בקרה)', () {
      final tab = withMatches();
      final restored = PdfBookTab.fromJson(tab.toJson());

      expect(restored.externalMatches.value?.pages, const [3, 8, 12]);
    });
  });
}
