import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/semantic_search/models/semantic_result_item.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/semantic_search_tab.dart';

import '../helpers/memory_settings_cache.dart';

/// כשהחלון מאבד מיקוד או ממוזער (inactive ואחריו hidden), ReadingScreen
/// שולח FlushHistory. כשהמשתמש לא זז מאז, ההיסטוריה שתיכתב זהה לזו שבמסד:
/// אסור לכתוב אותה שוב, ואסור לגרום לחלון השני לטעון מחדש 200 רשומות.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('FlushHistory בלי שינוי אינו כותב ואינו מעיר את החלון השני', () async {
    final root = AppPaths.debugProfileDataRootPath;
    if (root == null || AppPaths.cachedDataRootPath != root) {
      throw StateError('History tests require the isolated test profile.');
    }
    await Settings.init(cacheProvider: MemorySettingsCache());
    final directory = Directory.systemTemp.createTempSync('history_flush_');
    final database = UserStateDatabase.openAt('${directory.path}/state.db');
    final previousInline = UserStateDatabase.debugWriteInline;
    UserStateDatabase.debugWriteInline = true;
    final store = UserStateListStore(database: database);
    final current = SemanticSearchTab(
      options: const SemanticQueryOptions(query: 'צדקה'),
    );
    addTearDown(() {
      current.dispose();
      store.dispose();
      database.close();
      UserStateDatabase.debugWriteInline = previousInline;
      directory.deleteSync(recursive: true);
    });

    // 200 רשומות היסטוריה, כמו אצל משתמש רגיל.
    await store.write('history', 'history', [
      for (var i = 0; i < 200; i++)
        Bookmark(
          ref: 'ספר $i עמוד ${i + 1}',
          book: TextBook(title: 'ספר $i'),
          index: i,
        ).toJson(),
    ]);

    var writes = 0;
    final writesSub = store.changes.listen((_) => writes++);
    addTearDown(writesSub.cancel);

    // שני חלונות: לכל אחד מאגר ו-bloc משלו, על אותו מסד.
    final window = HistoryBloc(
      HistoryRepository(store: store),
      currentTab: () => current,
    );
    final other = HistoryBloc(HistoryRepository(store: store));
    addTearDown(window.close);
    addTearDown(other.close);
    for (final bloc in [window, other]) {
      if (bloc.state is! HistoryLoaded || bloc.state.history.isEmpty) {
        await bloc.stream.firstWhere(
          (s) => s is HistoryLoaded && s.history.isNotEmpty,
        );
      }
    }
    final title = SemanticSearchTab.titleFor('צדקה');
    var otherReloads = 0;
    final otherSub = other.stream.listen((_) => otherReloads++);
    addTearDown(otherSub.cancel);

    // יציאה ראשונה מהחלון: הכרטיסייה הפעילה נרשמת בראש ההיסטוריה.
    window.add(FlushHistory());
    await other.stream.firstWhere(
      (s) => s.history.isNotEmpty && s.history.first.ref == title,
    );
    await pumpEventQueue();
    expect(writes, 1);
    final reloadsAfterFirst = otherReloads;

    // מזעור החלון (hidden אחרי inactive) ויציאה נוספת, בלי שום תזוזה.
    window.add(FlushHistory());
    await pumpEventQueue();
    window.add(FlushHistory());
    await pumpEventQueue(times: 50);

    expect(writes, 1, reason: 'ההיסטוריה לא השתנתה — אין מה לכתוב');
    expect(
      otherReloads,
      reloadsAfterFirst,
      reason: 'החלון השני אינו טוען מחדש היסטוריה שלא השתנתה',
    );
    expect(window.state.history.first.ref, title);
    expect(window.state.history, hasLength(200));
  });
}
