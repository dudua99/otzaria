import 'dart:io';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/text_book/utils/inline_notes_utils.dart' as notes;
import 'package:otzaria/text_book/utils/section_search_utils.dart';
import 'package:otzaria/utils/text/text_manipulation.dart' as utils;

final RegExp _old = RegExp(r'[\u200B-\u200F\u202A-\u202E\u2066-\u2069\uFEFF\u034F\uFB1E]');
String oldInv(String t) => t.replaceAll(_old, '');
void main() {
  test('equal', () async {
    final files = [
      ...Directory('/root/w/books200').listSync().whereType<File>().where((f) => f.path.endsWith('.txt')),
      ...['1','3860','3900','7414','5869'].map((i) => File('/root/w/books/$i.txt')),
    ];
    var books = 0, lines = 0, withInv = 0, diffs = 0;
    final per = <String>[];
    for (final f in files) {
      books++;
      final cleaned = <String>[];
      for (final l in f.readAsStringSync().split('\n')) {
        lines++;
        // 1) the function itself on raw and on every intermediate stage of the cleaning
        final s1 = notes.stripInlineNotesForSearch(l);
        for (final s in [l, s1, utils.decodeHtmlEntities(s1.contains('<') ? utils.removeHtmlTags(s1) : s1)]) {
          if (utils.removeSearchInvisibles(s) != oldInv(s)) diffs++;
        }
        if (oldInv(l) != l) withInv++;
        cleaned.add(cleanLineForSearch(l));
      }
      per.add(sha256.convert(utf8.encode(cleaned.join('\n'))).toString());
    }
    // ignore: avoid_print
    print('books=$books lines=$lines linesWithInvisibles=$withInv diffs=$diffs cleanSha=${sha256.convert(utf8.encode(per.join()))}');
    expect(diffs, 0);
  }, timeout: const Timeout(Duration(minutes: 20)));
}
