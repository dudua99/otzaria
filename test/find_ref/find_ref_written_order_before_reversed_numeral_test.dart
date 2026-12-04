import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/find_ref/repository/reference_books_cache.dart';

import 'support/seeded_reference_library.dart';

/// "רמבן במ": קריאה לפי סדר האותיות שנכתבו (ב"מ) קודמת לקריאת "במ" הפוכה
/// כמספר 42 ("מב"), שנשארת זמינה אחריה (#6412).
/// הכותרות, הכינויים וסדר הספרים מ-seforim.db (ספרייה v41).

const _rambanBereshit = (
  id: 3628,
  title: 'רמב"ן על בראשית',
  acronyms: [
    'פירוש הרמבן לבראשית',
    'פירוש רמבן לבראשית',
    'רמב. על בראשית',
    'רמב.ן על בראשית',
    'רמבן-בראשית',
  ],
);

const _rambanShabbat = (
  id: 1963,
  title: 'חידושי רמב"ן על שבת',
  acronyms: ['חידושי רמבן שבת', 'רמב"ן שבת', 'שבת רמבן'],
);

const _rambanBavaMetzia = (
  id: 1982,
  title: 'חידושי רמב"ן על בבא מציעא',
  acronyms: [
    'חידושי רמב"ן בבא מציעא',
    'חידושי רמבן על במ',
    'רמב"ן בבא מציעא',
    'רמב"ן על בבא מציעא',
    'רמבן בבא מציעא חידושים',
  ],
);

void main() {
  tearDown(resetSeededLibrary);

  for (final query in ['רמבן במ', 'רמבן ב"מ']) {
    test('"$query" — חידושי רמב"ן על בבא מציעא לפני "מב"', () async {
      seedLibrary(const [_rambanBereshit, _rambanShabbat, _rambanBavaMetzia]);
      await ReferenceBooksCache.instance
          .prepareFuzzyVocabularyIndexForTesting();
      final results = await buildFindRefRepo(
        tocEntries: {
          _rambanBereshit.id: [
            {
              'reference': '${_rambanBereshit.title} פרק מב',
              'segment': 3000,
              'level': 2,
            },
          ],
          _rambanShabbat.id: [
            {
              'reference': '${_rambanShabbat.title} דף מב.',
              'segment': 400,
              'level': 2,
            },
          ],
        },
      ).findRefs(query);

      expect(results.map((r) => r.reference), [
        _rambanBavaMetzia.title,
        '${_rambanBereshit.title} פרק מב',
        '${_rambanShabbat.title} דף מב.',
      ]);
    });
  }
}
