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

Bookmark _b(int i, {String w = 'w1'}) => Bookmark(
  ref: 'בראשית $i',
  book: TextBook(title: 'ספר $i'),
  index: i,
  workspaceId: w,
  createdAt: DateTime(2026, 1, 1).add(Duration(minutes: i)),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late UserStateDatabase dbA, dbB;
  late UserStateListStore storeA, storeB;
  late BookmarkRepository repoA, repoB;
  late BookmarkBloc blocA;

  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    dir = Directory.systemTemp.createTempSync('qa_speed33_');
    final path = '${dir.path}/state.db';
    dbA = UserStateDatabase.openAt(path);
    dbB = UserStateDatabase.openAt(path);
    storeA = UserStateListStore(database: dbA);
    storeB = UserStateListStore(database: dbB);
    repoA = BookmarkRepository(store: storeA);
    repoB = BookmarkRepository(store: storeB);
    await repoA.overwrite([for (var i = 0; i < 50; i++) _b(i)]);
    blocA = BookmarkBloc(repoA);
    await blocA.stream.firstWhere((s) => s.bookmarks.length == 50);
  });

  tearDown(() async {
    await blocA.close();
    storeA.dispose();
    storeB.dispose();
    dbA.close();
    dbB.close();
    dir.deleteSync(recursive: true);
  });

  test('second window adds while first window state is stale: both kept', () async {
    await repoB.mutateBookmarks((c) => [_b(999), ...c]);
    final removed = blocA.state.bookmarks[3];
    expect(await blocA.removeBookmarkAndSave(3), isTrue);
    final ids = blocA.state.bookmarks.map((b) => b.bookmarkIdentity).toList();
    expect(ids, contains(_b(999).bookmarkIdentity));
    expect(ids, isNot(contains(removed.bookmarkIdentity)));
    expect(ids, hasLength(50));
    final stored = await repoB.loadBookmarks();
    expect(stored.map((b) => b.bookmarkIdentity), ids);
  });

  test('undecodable entries survive a removal', () async {
    final raw = await storeA.read('bookmarks', 'key-bookmarks');
    await storeA.write('bookmarks', 'key-bookmarks', [
      ...raw,
      {'garbage': true},
      'not a map',
    ]);
    expect(await blocA.removeBookmarkAndSave(0), isTrue);
    final after = await storeA.read('bookmarks', 'key-bookmarks');
    expect(after, hasLength(raw.length - 1 + 2));
    expect(after, contains(equals({'garbage': true})));
    expect(after, contains('not a map'));
  });

  test('quick sequence: three removals without awaiting', () async {
    final ids = [
      for (final i in [5, 5, 5]) blocA.state.bookmarks[i].bookmarkIdentity,
    ];
    // after each optimistic emit index 5 points to the next one
    final a = blocA.state.bookmarks[5].bookmarkIdentity;
    final b = blocA.state.bookmarks[6].bookmarkIdentity;
    final c = blocA.state.bookmarks[7].bookmarkIdentity;
    expect(ids.toSet(), {a});
    final f1 = blocA.removeBookmarkAndSave(5);
    final f2 = blocA.removeBookmarkAndSave(5);
    final f3 = blocA.removeBookmarkAndSave(5);
    expect(await Future.wait([f1, f2, f3]), [true, true, true]);
    final now = blocA.state.bookmarks.map((x) => x.bookmarkIdentity).toList();
    expect(now, hasLength(47));
    expect(now, isNot(contains(a)));
    expect(now, isNot(contains(b)));
    expect(now, isNot(contains(c)));
    final stored = await repoA.loadBookmarks();
    expect(stored.map((x) => x.bookmarkIdentity), now);
  });

  test('peer window in same process gets a change signal; own window none', () async {
    final repoA2 = BookmarkRepository(store: storeA);
    var peer = 0, own = 0;
    final s1 = repoA2.remoteChanges.listen((_) => peer++);
    final s2 = repoA.remoteChanges.listen((_) => own++);
    expect(await blocA.removeBookmarkAndSave(1), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(peer, 1);
    expect(own, 0);
    await s1.cancel();
    await s2.cancel();
  });

  test('removing an identity that another window already removed', () async {
    final target = blocA.state.bookmarks[2];
    await repoB.removeBookmarkByIdentity(target.bookmarkIdentity);
    expect(await blocA.removeBookmarkAndSave(2), isTrue);
    expect(blocA.state.bookmarks, hasLength(49));
    expect(
      blocA.state.bookmarks.map((b) => b.bookmarkIdentity),
      isNot(contains(target.bookmarkIdentity)),
    );
  });

  test('empty list after removing the last bookmark', () async {
    await repoA.overwrite([_b(1)]);
    final bloc = BookmarkBloc(repoA);
    await bloc.stream.firstWhere((s) => s.bookmarks.length == 1);
    expect(await bloc.removeBookmarkAndSave(0), isTrue);
    expect(bloc.state.bookmarks, isEmpty);
    expect(await repoA.loadBookmarks(), isEmpty);
    await bloc.close();
  });

  test('write failure: returns false and state returns to stored', () async {
    final failing = _FailingRepo(store: storeA);
    final bloc = BookmarkBloc(failing);
    await bloc.stream.firstWhere((s) => s.bookmarks.length == 50);
    expect(await bloc.removeBookmarkAndSave(0), isFalse);
    expect(bloc.state.bookmarks, hasLength(50));
    await bloc.close();
  });
}

class _FailingRepo extends BookmarkRepository {
  _FailingRepo({super.store});
  @override
  Future<List<Bookmark>> removeBookmarkByIdentity(String identity) =>
      Future.error(StateError('disk'));
}
