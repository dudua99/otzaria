import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/db_read_worker.dart';
import 'package:otzaria/tools/dictionary/repository/dictionary_lookup_repository.dart';

int _rssMb() => ProcessInfo.currentRss ~/ (1024 * 1024);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final db = Platform.environment['REAL_DB']!;
  test('dict', () async {
    final which = Platform.environment['WHICH']!;
    final r0 = _rssMb();
    final sw = Stopwatch()..start();
    Object? keep;
    if (which == 'laaz') {
      await DbReadWorker.lineContents(db, 1);
      sw.reset();
      final lines = await DbReadWorker.lineContents(db, 5813);
      final readMs = sw.elapsedMilliseconds;
      final ps = Stopwatch()..start();
      final entries = LaazDictionaryEntry.parseLines(lines);
      final parseMs = ps.elapsedMilliseconds;
      var chars = 0;
      for (final e in entries) {
        chars += e.entryNumber.length + e.sourceReference.length + e.lemma.length + e.laazHebrew.length + e.laazLatin.length + e.meaning.length + (e.note?.length ?? 0) + (e.english?.length ?? 0);
      }
      var lineChars = 0;
      for (final l in lines) { lineChars += l.length; }
      // ignore: avoid_print
      print('DICT laaz parseMs=$parseMs entryChars=$chars lineChars=$lineChars');
      keep = entries;
      // ignore: avoid_print
      print('DICT laaz lines=${lines.length} entries=${entries.length} readMs=$readMs totalMs=${sw.elapsedMilliseconds}');
    } else if (which == 'acronyms') {
      final a = await rootBundle.loadString('assets/Acronyms.json');
      final v = await rootBundle.loadString('assets/acronym_number_variants.json');
      keep = DictionaryLookupRepository.decodeAcronymIndex(a, numberVariantsJson: v);
      // ignore: avoid_print
      print('DICT acronyms totalMs=${sw.elapsedMilliseconds}');
    } else {
      final s = await rootBundle.loadString('assets/dictionary.json');
      keep = DictionaryLookupRepository.decodeAramaicIndex(s);
      // ignore: avoid_print
      print('DICT aramaic totalMs=${sw.elapsedMilliseconds}');
    }
    for (var i = 0; i < 3; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 300));
    }
    // ignore: avoid_print
    print('DICT $which rss ${_rssMb() - r0} MB (kept ${keep.hashCode != 0})');
    DbReadWorker.disposeForTesting();
  });
}
