// #7050: הטעינה בשני שלבים עם תיקיית היברובוקס. אחרי שהעץ הוצג, השלב השני
// מחליף אותו בעותק ממוזג בלי מצב טעינה, ובלי לשנות את מה שמזהה את השורות.
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/bloc/library_state.dart';
import 'package:otzaria/library/hidden/hidden_library_selection.dart';
import 'package:otzaria/library/hidden/hidden_library_store.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';

import '../../helpers/memory_settings_cache.dart';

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

  // אותו Future בכל קריאה, כמו המטמון של המאגר האמיתי.
  @override
  late final Future<LocalHebrewBooksForTree> localHebrewBooksForTree =
      Future.value((books: folderBooks, mapping: const <int, List<int>>{}));
}

Category _shelf(Library library, int shelf) {
  final category = Category(
    title: 'מדף $shelf',
    description: '',
    shortDescription: '',
    order: shelf,
    subCategories: [],
    books: [],
    parent: library,
    isOfficial: true,
  );
  for (var i = 0; i < 3; i++) {
    category.books.add(
      TextBook(id: shelf * 100 + i, title: 'ספר $shelf-$i', category: category),
    );
  }
  return category;
}

Library _officialLibrary() {
  final library = Library(categories: []);
  for (var shelf = 0; shelf < 10; shelf++) {
    library.subCategories.add(_shelf(library, shelf));
  }
  return library;
}

PdfBook _hebrewBook(int id, {String topics = ''}) => PdfBook(
  id: id,
  title: 'היברובוקס $id',
  path: '/hb/$id.pdf',
  topics: topics,
  externalLibraryId: 'hb:$id',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => Settings.init(cacheProvider: MemorySettingsCache()));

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
}
