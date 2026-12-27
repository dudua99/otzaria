import 'dart:io';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tools/aramaic_dictionary/aramaic_dictionary_screen.dart';
import 'package:otzaria/tools/dictionary/repository/dictionary_lookup_repository.dart';

/// רשימת העיון כפי שהמסך חישב אותה בכל פתיחה עד עכשיו.
List<List<String>> _browseAsScreenBuiltIt(DictionaryLookupRepository repo) {
  final merged = mergeAramaicMatches(
    buildAramaicRows(
      repo.getAllAramaicEntries(),
      repo.getAramaicNormalizedKeys(),
    ),
  )..sort((a, b) => a['aramaicPlain']!.compareTo(b['aramaicPlain']!));
  return [
    for (final e in merged) [e['aramaic']!, e['hebrew']!],
  ];
}

List<List<String>> _shape(List<AramaicDictionaryEntry> entries) => [
  for (final e in entries) [e.aramaic, e.hebrew],
];

void main() {
  final jsonString = File('assets/dictionary.json').readAsStringSync();

  test('רשימת העיון נבנית עם האינדקס, ב-isolate, וזהה לזו שהמסך בנה', () async {
    final index = await Isolate.run(
      () => DictionaryLookupRepository.decodeAramaicIndex(jsonString),
    );
    final repo = DictionaryLookupRepository(
      loadAramaicEntries: () async => index.entries,
    );
    await repo.ensureAramaicLoaded();

    final expected = _browseAsScreenBuiltIt(repo);
    expect(expected.length, greaterThan(10000));
    expect(_shape(index.browse), expected);
    expect(_shape(repo.getAramaicBrowseEntries()), expected);
  });

  test('מפתח זהה: "פשיטא" קודם גם כשמילון אחר מופיע לפניו בקלט', () async {
    const other = 'מילון שיח ישראל';
    final repo = DictionaryLookupRepository(
      loadAramaicEntries: () async => const [
        AramaicDictionaryEntry(
          aramaic: 'בָּתַר',
          hebrew: 'אחר',
          dictionary: other,
        ),
        AramaicDictionaryEntry(aramaic: 'אַבָּא', hebrew: 'אב'),
        AramaicDictionaryEntry(aramaic: 'בתר', hebrew: 'אחרי'),
      ],
    );
    await repo.ensureAramaicLoaded();

    expect(
      _shape(repo.getAramaicBrowseEntries()),
      _browseAsScreenBuiltIt(repo),
    );
    expect(_shape(repo.getAramaicBrowseEntries()), [
      ['אַבָּא', 'אב'],
      ['בתר', 'אחרי *** אחר'],
    ]);
  });
}
