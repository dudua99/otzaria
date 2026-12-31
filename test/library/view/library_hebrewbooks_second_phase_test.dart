// #7050: בכל פתיחה עם תיקיית היברובוקס, השלב השני (ExternalBooksChanged אחרי
// deferHebrewBooks) מחליף את העץ בעותק חדש. מה שעל המסך לא אמור לזוז, להיבנות
// מחדש או להציג טעינה.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/library/hidden/hidden_library_store.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/library/services/hebrew_books_tree_merge.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';

import '../../test_helpers/memory_cache_provider.dart';
import 'library_panel_harness.dart';

class _NoHidden extends HiddenLibraryStore {
  @override
  HiddenLibrarySelection load() => const HiddenLibrarySelection();
}

/// מאגר עם עץ רשמי ותיקיית היברובוקס, כמו בהפעלה של המדווח.
class _HebrewBooksRepository extends DataRepository {
  _HebrewBooksRepository(Library official, this.folderBooks) {
    library = Future.value(official);
  }

  final List<PdfBook> folderBooks;

  @override
  Future<LocalHebrewBooksForTree> get localHebrewBooksForTree =>
      Future.value((books: folderBooks, mapping: const <int, List<int>>{}));
}

/// עץ של שלב א' (בלי היברובוקס): מדף פתוח ארוך, ועוד מדפים סגורים.
Library _officialLibrary() => panelLibrary([
  for (var shelf = 0; shelf < 40; shelf++)
    panelCategory(
      'מדף $shelf',
      order: shelf,
      isOfficial: true,
      books: (self) => [
        for (var i = 0; i < (shelf == 2 ? 12 : 3); i++)
          TextBook(
            id: shelf * 100 + i,
            title: 'ספר $shelf-$i',
            category: self,
            topics: '',
          ),
      ],
    ),
]);

PdfBook _hebrewBook(int id, {String topics = ''}) => PdfBook(
  id: id,
  title: 'היברובוקס $id',
  path: '/hb/$id.pdf',
  topics: topics,
  externalLibraryId: 'hb:$id',
);

/// השורה הגלויה הלא-דבוקה ששמה [title].
Element _visibleRow(String title) => find
    .byWidgetPredicate((w) => w is LibraryRow && w.title == title)
    .evaluate()
    .firstWhere((row) => !isStickyCopy(row));

/// שורת ספר ושורת מדף שגלויות אחרי הגלילה.
const _anchors = ['ספר 2-10', 'מדף 6'];

/// המקום של כל שורה ב-[titles] וה-State-ים שבינה לבין הרשימה.
Map<String, ({Offset position, List<State> states})> _snapshot(
  WidgetTester tester,
  List<String> titles,
) {
  final treeKey = panelTree.evaluate().single.widget.key;
  return {
    for (final title in titles)
      title: () {
        final row = _visibleRow(title);
        final states = <State>[];
        row.visitAncestorElements((ancestor) {
          if (ancestor is StatefulElement) states.add(ancestor.state);
          return ancestor.widget.key != treeKey;
        });
        return (
          position: tester.getTopLeft(find.byWidget(row.widget)),
          states: states,
        );
      }(),
  };
}

void main() {
  setUp(() => Settings.init(cacheProvider: MemoryCacheProvider()));

  test('הטעינה בשני שלבים: השלב השני אינו מציג טעינה ושומר שורות', () async {
    await Settings.setValue(SettingsRepository.keyHebrewBooksPath, '/hb');
    final official = _officialLibrary();
    final bloc = LibraryBloc(
      repository: _HebrewBooksRepository(official, [
        _hebrewBook(9001),
        _hebrewBook(9002, topics: 'מדף 6'),
      ]),
      hiddenStore: _NoHidden(),
    );
    addTearDown(bloc.close);
    final states = <LibraryState>[];
    final sub = bloc.stream.listen(states.add);
    addTearDown(sub.cancel);

    bloc.add(LoadLibrary());
    final merged = await bloc.stream
        .firstWhere(
          (state) => state.library!.getAllBooks().any((b) => b.id == 9002),
        )
        .timeout(const Duration(seconds: 5));
    await Future<void>.delayed(Duration.zero);

    final firstShown = states.indexWhere(
      (state) => !state.isLoading && state.library != null,
    );
    expect(
      states[firstShown].library!.getAllBooks().any((b) => b.id == 9001),
      isFalse,
      reason: 'שלב א\' בלי היברובוקס',
    );
    expect(
      [for (final state in states.skip(firstShown)) state.isLoading],
      everyElement(isFalse),
      reason: 'אחרי שהעץ הוצג אין עוד מצב טעינה',
    );
    expect(merged.searchResults, isNull);
    // מפתחות השורות בעץ: נתיב לתיקייה, זהות האובייקט לספר.
    List<String> paths(Library library) => [
      for (final category in library.getAllCategories()) category.path,
    ];
    expect(paths(merged.library!), containsAllInOrder(paths(official)));
    for (final book in official.getAllBooks()) {
      expect(
        merged.library!.getAllBooks(),
        contains(same(book)),
        reason: '${book.title} נשאר אותו אובייקט',
      );
    }
  });

  for (final (name, mapping) in [
    ('ספרים בלי מקום בעץ (תיקיית היברובוקס בסוף)', const <int, List<int>>{}),
    (
      'ספרים ליד מהדורת אוצריא במדף סגור',
      const {
        9001: [3500],
        9002: [3501],
      },
    ),
  ]) {
    testWidgets('השלב השני של היברובוקס לא מזיז את העץ: $name', (
      tester,
    ) async {
      final official = _officialLibrary();
      final harness = await LibraryPanelHarness.pump(
        tester,
        state: LibraryState(library: official),
      );
      await harness.tapRow(tester, 'מדף 2');
      expect(find.text('ספר 2-0'), findsWidgets);

      await tester.drag(panelTree, const Offset(0, -200));
      await harness.settle(tester);
      final before = _snapshot(tester, _anchors);

      final merged = mergeHebrewBooksIntoLibrary(official, [
        _hebrewBook(9001),
        _hebrewBook(9002),
        _hebrewBook(9003),
      ], mapping);
      expect(identical(merged, official), isFalse);
      harness.stub.show(LibraryState(library: merged));
      final loaderFrames = <int>[];
      for (var frame = 0; frame < 10; frame++) {
        await tester.pump(const Duration(milliseconds: 16));
        if (find.text('טוען את הספרייה').evaluate().isNotEmpty ||
            find.text('מחפש...').evaluate().isNotEmpty) {
          loaderFrames.add(frame);
        }
      }

      expect(loaderFrames, isEmpty, reason: 'אין שכבת טעינה בשלב השני');
      final after = _snapshot(tester, _anchors);
      for (final title in _anchors) {
        expect(
          after[title]!.position,
          before[title]!.position,
          reason: '$title לא זזה',
        );
        expect(
          after[title]!.states,
          orderedEquals(before[title]!.states),
          reason: '$title לא נבנית מחדש',
        );
      }
    });
  }
}
