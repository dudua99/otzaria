import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/text_book/utils/reading_position.dart';
import 'package:otzaria/utils/file/hive_utils.dart';

void main() {
  final samples = <Bookmark>[
    Bookmark(
      ref: 'בראשית א, א',
      book: TextBook(title: 'בראשית', id: 1, categoryId: 2, heCategories: 'תנ״ך, תורה', versionTitle: 'v'),
      index: 3,
      commentatorsToShow: ['רש"י על בראשית'],
      hasExplicitCommentators: true,
      workspaceId: 'w1',
      workspaceName: 'שולחן',
      readingAnchor: const ReadingAnchor(line: 3, alignment: 0.2, intraLineFraction: 0.4),
      historySlot: 'pane:1',
      navigationHistory: {'back': [1, 2]},
      createdAt: DateTime(2026, 12, 31, 10),
      label: 'תווית',
    ),
    Bookmark(
      ref: 'מצה',
      book: TextBook(title: 'מצה'),
      index: 0,
      isSearch: true,
      searchScopeFacets: ['/תנ"ך', '/תלמוד'],
      searchFilterFacets: ['/תנ"ך'],
      distance: 2,
      searchConfiguration: {'searchMode': 'advanced', 'currentFacets': ['x'], 'searchScopeFacets': ['y'], 'distance': 2},
      negativeSearchText: 'חמץ',
      alternativeWords: {0: ['מצות']},
      createdAt: DateTime(2026, 12, 31, 11),
    ),
    Bookmark(
      ref: 'קובץ',
      book: PdfBook(title: 'קובץ', path: '/tmp/א.pdf', source: BookSource.user, id: 9),
      index: 12,
      targetKind: BookmarkTargetKind.book,
      pdfCommentatorsHeading: 'כותרת',
      createdAt: DateTime(2026, 12, 31, 12),
    ),
  ];
  for (final b in samples) {
    test('round trip keeps stored JSON: ${b.ref}', () {
      final once = jsonEncode(b.toJson());
      final copy = Bookmark.fromJson(castMap(jsonDecode(once)));
      expect(jsonEncode(copy.toJson()), once);
      expect(copy.historyKey, b.historyKey);
    });
  }
}
