// a: mode dir native [libraryDir]
// search: opened for search only; writer: opened for writing, no merge; merge: as the app (UserIndex.open + update(merge: true));
// query: lines + 20 query counts.
import 'dart:io';
import 'package:otzaria_search/otzaria_search.dart';
import 'package:otzaria_search/seforim_db.dart';
import 'common.dart';

const queries = ['אמר', 'רבי', 'שבת', 'תורה', 'ישראל', 'משה', 'הלכה', 'מצוה', 'ברכה', 'קדוש',
  'אלא', 'פסח', 'כהן', 'דבר', 'שמים', 'טעם', 'מלך', 'ארץ', 'חכמים', 'אבות'];

Future<void> main(List<String> a) async {
  final mode = a[0], dir = a[1], native = a[2];
  SeforimNative.load(native);
  stdout.writeln('BEFORE $mode ${state(dir)}');
  switch (mode) {
    case 'search':
      final i = SeforimIndex.openReadOnly(dir);
      final n = i.numLines;
      await Future<void>.delayed(const Duration(seconds: 15));
      i.closeAndWait();
      stdout.writeln('lines=$n');
    case 'searchShared':
      final i = SeforimIndex.openSharedReadOnly(dir);
      await Future<void>.delayed(const Duration(seconds: 15));
      i.closeAndWait();
    case 'writer':
      final i = SeforimIndex.openShared(dir, noMerge: true);
      final w = i.openWriter(heapBytes: 30000000, threads: 1);
      w.closeAndWait();
      i.closeAndWait();
    case 'merge':
      const opts = IndexOptions(positions: true, keepMarks: true, textParts: true);
      final worker = await SearchWorker.spawn(a[3], nativePath: native);
      final (user, _) = await UserIndex.open(worker, dir, library: opts);
      final ro = SeforimIndex.openReadOnly(dir);
      while (ro.backgroundMergeRunning) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      ro.closeAndWait();
      await user.update(merge: true, threads: 1);
      await user.close();
      await worker.close();
    case 'query':
      final i = SeforimIndex.openReadOnly(dir);
      stdout.writeln('lines=${i.numLines}');
      for (final q in queries) {
        final c = i.count(SearchOptions(terms: [WordSpec(q)]));
        final byBook = (c.byBook.entries.toList()..sort((x, y) => x.key.compareTo(y.key))).map((e) => '${e.key}:${e.value}').join(',');
        final vals = (c.byBook.values.toList()..sort()).join(',');
        stdout.writeln('Q $q total=${c.total} exact=${c.exact} books=${c.byBook.length} counts=$vals hash=${byBook.hashCode}');
      }
      i.closeAndWait();
  }
  stdout.writeln('AFTER $mode ${state(dir)}');
}
