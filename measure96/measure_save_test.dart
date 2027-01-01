// Local measurement only, never committed.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/core/user_state/window_session_store.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';

import '../helpers/memory_settings_cache.dart';

Bookmark _entry(int i) => Bookmark(
  ref: 'בראשית $i',
  book: TextBook(title: 'ספר $i'),
  index: i,
  createdAt: DateTime(2026, 1, 1).add(Duration(minutes: i)),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('time of one save', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    final dir = Directory.systemTemp.createTempSync('measure_save_');
    final db = UserStateDatabase.openAt('${dir.path}/state.db');
    final store = UserStateListStore(database: db);
    final repo = HistoryRepository(store: store);
    await repo.overwrite([for (var i = 0; i < 200; i++) _entry(i)]);
    final tabs = [
      for (var i = 0; i < 15; i++)
        TextBookTab(book: TextBook(title: 'ספר פתוח $i'), index: i * 37),
    ];
    final bloc = HistoryBloc(repo);
    await bloc.stream.firstWhere((s) => s is HistoryLoaded);
    final tabsRepo = TabsRepository(
      sessions: WindowSessionStore(database: db),
      window: WindowTabsSession(slot: () => 1),
    );
    final hist = <int>[];
    final tab = <int>[];
    for (var r = 0; r < 25; r++) {
      final sw = Stopwatch()..start();
      final next = bloc.stream.firstWhere((s) => s is HistoryLoaded);
      bloc.add(
        BulkAddHistory([
          Bookmark(
            ref: 'ספר פתוח 0',
            book: TextBook(title: 'ספר פתוח 0'),
            index: r,
            createdAt: DateTime.now(),
          ),
        ]),
      );
      await next;
      hist.add(sw.elapsedMicroseconds);
      sw
        ..reset()
        ..start();
      await tabsRepo.saveTabs(tabs, 0);
      tab.add(sw.elapsedMicroseconds);
    }
    hist.sort();
    tab.sort();
    // ignore: avoid_print
    print('MEASURE history flush median ${hist[12]}us p90 ${hist[22]}us; '
        'saveTabs(15) median ${tab[12]}us p90 ${tab[22]}us');
    await bloc.close();
    store.dispose();
    db.close();
    dir.deleteSync(recursive: true);
  });
}
