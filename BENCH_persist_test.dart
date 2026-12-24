import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_list_store.dart';
import 'package:otzaria/core/user_state/window_session_store.dart';
import 'package:otzaria/core/windowing/runner_window_channel.dart';
import 'package:otzaria/history/history_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';

import '../helpers/memory_settings_cache.dart';

/// Sums the gaps (> 0.15 ms) between consecutive zero-timers: time the UI
/// isolate was busy with something else while [body] ran.
Future<double> uiBusy(Future<void> Function() body) async {
  var running = true;
  var busy = 0;
  final sw = Stopwatch()..start();
  var last = sw.elapsedMicroseconds;
  void tick() {
    final now = sw.elapsedMicroseconds;
    if (now - last > 150) busy += now - last;
    last = now;
    if (running) Timer.run(tick);
  }
  Timer.run(tick);
  await body();
  await Future<void>.delayed(const Duration(milliseconds: 20));
  running = false;
  return busy / 1000;
}

String med(List<double> v) {
  final s = [...v]..sort();
  return s[s.length ~/ 2].toStringAsFixed(2);
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final inline = Platform.environment['BENCH_INLINE'] == '1';

  test('bench inline=$inline', () async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    RunnerWindowChannel.debugSupportedOverride = false;
    final dir = Directory.systemTemp.createTempSync('bench_');
    final database = UserStateDatabase.openAt('${dir.path}/state.db');
    final prev = UserStateDatabase.debugWriteInline;
    UserStateDatabase.debugWriteInline = inline;
    final store = UserStateListStore(database: database);
    await store.write('history', 'history', [
      for (var i = 0; i < 200; i++)
        Bookmark(
          ref: 'שולחן ערוך אורח חיים סימן $i סעיף ${i % 7 + 1}',
          book: TextBook(title: 'שולחן ערוך אורח חיים $i'),
          index: i * 37,
          commentatorsToShow: const ['משנה ברורה', 'מגן אברהם', 'טורי זהב'],
          workspaceName: 'שולחן עבודה ${i % 3}',
        ).toJson(),
    ]);
    final payloadBytes = (await database.database).select(
      "SELECT octet_length(payload_json) n FROM lists WHERE key='history'",
    ).single['n'];
    final repo = HistoryRepository(store: store);
    final peer = HistoryRepository(store: store);
    var peerSignals = 0;
    final sub = peer.remoteChanges.listen((_) => peerSignals++);
    final tabsRepo = TabsRepository(
      sessions: WindowSessionStore(database: database),
    );
    final tabs = [
      for (var i = 0; i < 30; i++)
        TextBookTab(
          book: TextBook(title: 'ספר $i'),
          index: i * 10,
          commentators: const ['רש"י', 'תוספות'],
        ),
    ];
    await tabsRepo.saveTabs(tabs, 3);
    // identical "flush": the active entry is already first.
    List<Bookmark> same(List<Bookmark> c) => [c.first, ...c.skip(1)];

    final uiFocus = <double>[], uiPeer = <double>[];
    for (var r = 0; r < 9; r++) {
      await Future<void>.delayed(const Duration(milliseconds: 30));
      uiFocus.add(await uiBusy(() async {
        await repo.mutateHistory(same);
        await tabsRepo.saveTabs(tabs, 3);
      }));
      uiPeer.add(await uiBusy(() => peer.load()));
    }
    // ignore: avoid_print
    print('BENCH-UI inline=$inline: UI-isolate busy per focus loss (writer) median of 9=${med(uiFocus)}ms all=${uiFocus.map((e) => e.toStringAsFixed(1)).toList()}; per peer reload=${med(uiPeer)}ms all=${uiPeer.map((e) => e.toStringAsFixed(1)).toList()}');
    final hist = <double>[], tab = <double>[], load = <double>[];
    final tabsEncode = <double>[];
    for (var r = 0; r < 11; r++) {
      await Future<void>.delayed(const Duration(milliseconds: 30));
      var sw = Stopwatch()..start();
      await repo.mutateHistory(same);
      hist.add(sw.elapsedMicroseconds / 1000);
      sw = Stopwatch()..start();
      await tabsRepo.saveTabs(tabs, 3);
      tab.add(sw.elapsedMicroseconds / 1000);
      sw = Stopwatch()..start();
      tabs.map((t) => t.toJson()).toList();
      tabsEncode.add(sw.elapsedMicroseconds / 1000);
      sw = Stopwatch()..start();
      await peer.load(); // what the other window does on each signal
      load.add(sw.elapsedMicroseconds / 1000);
    }
    // ignore: avoid_print
    print(
      'BENCH inline=$inline payload=$payloadBytes B; per focus loss (median of 11): '
      'history mutate=${med(hist)}ms tabs save=${med(tab)}ms '
      '(tabs toJson alone=${med(tabsEncode)}ms); peer reload (load)=${med(load)}ms; '
      'peer signals=$peerSignals',
    );
    await sub.cancel();
    for (final t in tabs) {
      t.dispose();
    }
    store.dispose();
    database.close();
    UserStateDatabase.debugWriteInline = prev;
    RunnerWindowChannel.debugSupportedOverride = null;
    dir.deleteSync(recursive: true);
  });
}
