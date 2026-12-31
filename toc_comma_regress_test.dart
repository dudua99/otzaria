import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/text_book/view/toc_filter.dart';

import '../support/search_engine_test_init.dart';

TocEntry _e(String text, int index, {int level = 2, TocEntry? parent}) =>
    TocEntry(text: text, index: index, level: level, parent: parent)
      ..children = [];

Future<void> main() async {
  final engineReady = await tryInitSearchEngine();

  test('comma query matches a single heading that has no comma', () {
    final root = _e('ספר', 0, level: 1);
    final heading = _e('הלכות שבת פרק א', 1, parent: root);
    root.children = [heading];
    final filtered = filterTocEntriesForSearch([root], 'הלכות שבת, פרק א');
    final texts = <String>[];
    void walk(List<TocEntry> l) {
      for (final e in l) {
        texts.add(e.text);
        walk(e.children);
      }
    }

    walk(filtered);
    expect(texts, contains('הלכות שבת פרק א'));
  }, skip: !engineReady);

  test('comma query with a partial last word still matches while typing', () {
    final root = _e('ספר', 0, level: 1);
    final heading = _e('בראשית, פרק א', 1, parent: root);
    root.children = [heading];
    final filtered = filterTocEntriesForSearch([root], 'בראשית, פר');
    final texts = <String>[];
    void walk(List<TocEntry> l) {
      for (final e in l) {
        texts.add(e.text);
        walk(e.children);
      }
    }

    walk(filtered);
    expect(texts, contains('בראשית, פרק א'));
  }, skip: !engineReady);
}
