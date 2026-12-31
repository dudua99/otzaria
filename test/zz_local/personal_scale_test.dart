import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../helpers/memory_settings_cache.dart';

Bookmark _entry(int i) => Bookmark(
  ref: 'בראשית פרק $i פסוק ${i % 30}',
  book: TextBook(title: 'ספר $i'),
  index: i,
  workspaceId: 'w${i % 30}',
  workspaceName: 'שולחן ${i % 30}',
  createdAt: DateTime(2026, 1, 1).add(Duration(minutes: i)),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // מדידה: זמן כולל של שמירת היסטוריה אחת, והפער הגדול ביותר בלולאת
  // האירועים של isolate הממשק בזמן השמירה (= קפיאה שהמשתמש מרגיש).
  test('history write 5000 rows', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    final dir = Directory.systemTemp.createTempSync('scale_');
    final db = UserStateDatabase.openAt('${dir.path}/s.db');
    final store = UserStateListStore(database: db);
    final repo = HistoryRepository(store: store);
    await repo.overwrite([for (var i = 0; i < int.parse(Platform.environment["N"] ?? "5000"); i++) _entry(i)]);
    final bloc = HistoryBloc(repo);
    await bloc.stream.firstWhere((s) => s is HistoryLoaded);
    final rows = <String>[];
    for (var run = 0; run < 6; run++) {
      var last = DateTime.now();
      var maxGap = Duration.zero;
      final ticker = Timer.periodic(const Duration(milliseconds: 1), (_) {
        final now = DateTime.now();
        final gap = now.difference(last);
        if (gap > maxGap) maxGap = gap;
        last = now;
      });
      final sw = Stopwatch()..start();
      final done = bloc.stream.firstWhere(
        (s) => s is HistoryLoaded && s.history.first.index == -1 - run,
      );
      bloc.add(BulkAddHistory([_entry(-1 - run)]));
      await done;
      sw.stop();
      ticker.cancel();
      rows.add('run$run total=${sw.elapsedMilliseconds}ms maxUiGap=${maxGap.inMilliseconds}ms');
    }
    // ignore: avoid_print
    print('RESULT\n${rows.join('\n')}');
    await bloc.close();
    store.dispose();
    db.close();
    dir.deleteSync(recursive: true);
  });
}
