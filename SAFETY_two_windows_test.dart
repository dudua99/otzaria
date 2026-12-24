import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../helpers/memory_settings_cache.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  for (final inline in [true, false]) {
    test('A X, B X, A Y; throw; first insert (inline=$inline)', () async {
      await Settings.init(cacheProvider: MemorySettingsCache());
      final dir = Directory.systemTemp.createTempSync('safety_');
      final db = UserStateDatabase.openAt('${dir.path}/s.db');
      final prev = UserStateDatabase.debugWriteInline;
      UserStateDatabase.debugWriteInline = inline;
      final store = UserStateListStore(database: db);
      final a = Object(), b = Object();
      final viewA = <dynamic>[], viewB = <dynamic>[];
      final sub = store.changes.listen((c) async {
        final fresh = await store.read('h', 'h');
        if (!identical(c.origin, a)) viewA..clear()..addAll(fresh);
        if (!identical(c.origin, b)) viewB..clear()..addAll(fresh);
      });
      // first insert of an empty list into a missing row is written
      var r = await store.mutate('h', 'h', (c) => [], origin: a);
      expect(r, isEmpty);
      expect((await db.database).select("select 1 from lists where key='h'"), hasLength(1));
      viewA..clear()..addAll(await store.mutate('h', 'h', (c) => ['X'], origin: a));
      await pumpEventQueue();
      expect(viewB, ['X']);
      // B writes the same X a moment later (its view was stale on purpose)
      viewB.clear();
      viewB.addAll(await store.mutate('h', 'h', (c) => ['X'], origin: b));
      await pumpEventQueue();
      expect(viewB, ['X']);
      viewA..clear()..addAll(await store.mutate('h', 'h', (c) => ['Y'], origin: a));
      await pumpEventQueue();
      expect(viewA, ['Y']);
      expect(viewB, ['Y']);
      expect(await store.read('h', 'h'), ['Y']);
      // apply throws: nothing written, lock released, next write works
      await expectLater(
        store.mutate('h', 'h', (c) => throw StateError('x'), origin: b),
        throwsStateError,
      );
      await store.mutate('h', 'h', (c) => [...c, 'Z'], origin: b);
      await pumpEventQueue();
      expect(await store.read('h', 'h'), ['Y', 'Z']);
      expect(viewA, ['Y', 'Z']);
      await sub.cancel();
      store.dispose();
      db.close();
      UserStateDatabase.debugWriteInline = prev;
      dir.deleteSync(recursive: true);
    });
  }
}
