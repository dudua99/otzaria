import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/models/books.dart';

Bookmark _entry(int i) => Bookmark(
  ref: 'ספר $i, פרק ${i % 50}, פסוק ${i % 30}',
  book: TextBook(title: 'ספר מספר $i', id: 1000 + i, categoryId: 7),
  index: i * 13,
  commentatorsToShow: [for (var c = 0; c < 8; c++) 'מפרש $c על ספר $i'],
  hasExplicitCommentators: true,
  workspaceId: 'ws-1',
  workspaceName: 'ברירת מחדל',
  createdAt: DateTime(2026, 12, 1).add(Duration(minutes: i)),
  navigationHistory: {
    'back': [
      for (var s = 0; s < 20; s++) {'index': s * 7, 'ref': 'פרק $s'},
    ],
    'forward': [],
  },
);

void main() {
  test('history save cost probe', () async {
    final tmp = Directory.systemTemp.createTempSync('hprobe');
    final db = UserStateDatabase.openAt('${tmp.path}/s.db');
    final store = UserStateListStore(database: db);
    final repo = HistoryRepository(store: store);
    await repo.mutateHistory((_) => [for (var i = 0; i < 200; i++) _entry(i)]);
    final raw = await store.read('history', 'history');
    // ignore: avoid_print
    print('entries ${raw.length}');
    final ui = <int>[];
    final total = <int>[];
    for (var r = 0; r < 12; r++) {
      final sw = Stopwatch()..start();
      // UI isolate share = what mutate does on this isolate: fromJson all + toJson all
      final s2 = Stopwatch()..start();
      final items = raw.map((e) => Bookmark.fromJson(Map<String, dynamic>.from(e as Map))).toList();
      final back = items.map((b) => b.toJson()).toList();
      s2.stop();
      ui.add(s2.elapsedMicroseconds);
      await repo.mutateHistory((c) => [_entry(500 + r), ...c.take(199)]);
      sw.stop();
      total.add(sw.elapsedMicroseconds);
      expect(back.length, 200);
    }
    ui.sort();
    total.sort();
    // ignore: avoid_print
    print('UI decode+encode us median ${ui[6]} min ${ui.first} max ${ui.last}');
    // ignore: avoid_print
    print('mutate total us median ${total[6]} min ${total.first} max ${total.last}');
    db.close();
  });
}
