import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/text_book/utils/inline_notes_utils.dart' as notes;
import 'package:otzaria/text_book/utils/section_search_utils.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as utils;
void main() {
  test('steps', () async {
    for (final id in (Platform.environment['BOOKS'] ?? '7414,5869').split(',')) {
      final lines = File('/root/w/books/$id.txt').readAsStringSync().split('\n');
      for (var rep = 0; rep < 3; rep++) {
        final sw = Stopwatch()..start();
        final a = [for (final l in lines) notes.stripInlineNotesForSearch(l)];
        final t1 = sw.elapsedMilliseconds; sw.reset();
        final b0 = [for (final l in a) l.contains('<') ? utils.removeHtmlTags(l) : l];
        final t2a = sw.elapsedMilliseconds; sw.reset();
        final b = [for (final l in a) utils.stripHtmlForSearch(l)];
        final t2 = sw.elapsedMilliseconds; sw.reset();
        final inv = [for (final l in b0) utils.removeSearchInvisibles(l)];
        final t2b = sw.elapsedMilliseconds; sw.reset();
        final c = [for (final l in b) utils.removeVolwels(l)];
        final t3 = sw.elapsedMilliseconds; sw.reset();
        final d = [for (final l in c) utils.collapseWhitespace(l).trim()];
        final t4 = sw.elapsedMilliseconds; sw.reset();
        final e = [for (final l in lines) cleanLineForSearch(l)];
        final t5 = sw.elapsedMilliseconds;
        // ignore: avoid_print
        print('$id notes=$t1 htmlTagsOnly=$t2a stripHtmlForSearch=$t2 (invisiblesOnly=$t2b) removeVolwels=$t3 collapse=$t4 total=$t5 eq=${e.length == d.length} ${inv.length}');
      }
    }
  });
}
