import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../helpers/memory_settings_cache.dart';

Bookmark _entry(int i, {Book? book}) => Bookmark(
  ref: 'בראשית $i',
  book: book ?? TextBook(title: 'ספר $i'),
  index: i,
  createdAt: DateTime(2026, 1, 1).add(Duration(minutes: i)),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late UserStateDatabase database;
  late UserStateListStore store;

  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    directory = Directory.systemTemp.createTempSync('history_worker_safety_');
    // isolate כותב אמיתי, כמו באפליקציה.
    database = UserStateDatabase.openAt('${directory.path}/state.db');
    store = UserStateListStore(database: database);
  });

  tearDown(() async {
    store.dispose();
    database.close();
    directory.deleteSync(recursive: true);
  });

  test('רשומה שלא נפענחת נשמרת גם בשמירה ב-isolate הכותב', () async {
    final good = _entry(1).toJson();
    await store.write('history', 'history', [good, 'לא רשומה', 42]);
    final repository = HistoryRepository(store: store);
    final bloc = HistoryBloc(repository);
    addTearDown(bloc.close);
    await bloc.stream.firstWhere((state) => state is HistoryLoaded);

    final written = bloc.stream.firstWhere(
      (state) => state is HistoryLoaded && state.history.first.index == 2,
    );
    bloc.add(BulkAddHistory([_entry(2)]));
    await written;

    final raw = await store.readDecoded('history', 'history', (payload) {
      return jsonEncode(UserStateListStore.decodePayload(payload));
    });
    expect(raw, contains('"לא רשומה"'));
    expect(raw, contains('42'));
  });

  test('ה-state מחזיק את הספר המקורי של הטאב, עם עץ הקטגוריות', () async {
    final repository = HistoryRepository(store: store);
    final bloc = HistoryBloc(repository);
    addTearDown(bloc.close);
    await bloc.stream.firstWhere((state) => state is HistoryLoaded);
    final library = Library(categories: []);
    final category = Category(
      title: 'תנ"ך',
      description: '',
      shortDescription: '',
      order: 1,
      subCategories: [],
      books: [],
      parent: library,
    );
    final book = TextBook(title: 'בראשית', category: category);

    final written = bloc.stream.firstWhere(
      (state) => state is HistoryLoaded && state.history.isNotEmpty,
    );
    bloc.add(BulkAddHistory([_entry(7, book: book)]));
    final history = (await written).history;

    expect(identical(history.single.book, book), isTrue);
  });

  test('שני חלונות ששומרים יחד: אף רשומה לא הולכת לאיבוד', () async {
    final first = HistoryBloc(HistoryRepository(store: store));
    final second = HistoryBloc(HistoryRepository(store: store));
    addTearDown(first.close);
    addTearDown(second.close);
    for (final bloc in [first, second]) {
      if (bloc.state is! HistoryLoaded) {
        await bloc.stream.firstWhere((state) => state is HistoryLoaded);
      }
    }

    for (var i = 0; i < 10; i++) {
      first.add(BulkAddHistory([_entry(i)]));
      second.add(BulkAddHistory([_entry(100 + i)]));
    }
    // כל כתיבה עוברת בתור הכתיבה; מחכים עד שכל העשרים נשמרו (או 15 שניות).
    final all = {
      for (var i = 0; i < 10; i++) ...{i, 100 + i},
    };
    for (var t = 0; t < 150; t++) {
      final now = await HistoryRepository(store: store).loadHistory();
      if (now.map((b) => b.index).toSet().containsAll(all)) break;
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    final stored = await HistoryRepository(store: store).loadHistory();
    expect(
      stored.map((b) => b.index).toSet(),
      {
        for (var i = 0; i < 10; i++) ...{i, 100 + i},
      },
    );
  });
}
