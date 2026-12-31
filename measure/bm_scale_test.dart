import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/bookmarks/repository/bookmark_repository.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../helpers/memory_settings_cache.dart';

Bookmark _entry(int i) => Bookmark(
  ref: 'בראשית פרק $i פסוק ${i % 30}',
  label: i.isEven ? 'הערה $i' : null,
  book: TextBook(title: 'ספר ${i % 400}', categoryPath: 'תנך, תורה, ${i % 7}'),
  index: i,
  workspaceId: 'w${i % 30}',
  createdAt: DateTime(2026, 1, 1).add(Duration(minutes: i)),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('bookmark delete N rows', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    final n = int.parse(Platform.environment['N'] ?? '2000');
    final dir = Directory.systemTemp.createTempSync('bmscale_');
    final db = UserStateDatabase.openAt('${dir.path}/s.db');
    final store = UserStateListStore(database: db);
    final repo = BookmarkRepository(store: store);
    await repo.mutateBookmarks((_) => [for (var i = 0; i < n; i++) _entry(i)]);
    final bloc = BookmarkBloc(repo);
    await bloc.stream.firstWhere((s) => s.bookmarks.length == n);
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
      await bloc.removeBookmarkAndSave(run * 7);
      sw.stop();
      ticker.cancel();
      rows.add('${sw.elapsedMilliseconds}\t${maxGap.inMilliseconds}');
    }
    // ignore: avoid_print
    print('RESULT n=$n\n${rows.join('\n')}\nEND');
    await bloc.close();
    store.dispose();
    db.close();
    dir.deleteSync(recursive: true);
  });
}
