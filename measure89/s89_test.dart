// Local-only harness for libupd0101 (never part of a PR).
// MODE=v44: build the index on v44, create notes, bookmarks, history.
// MODE=upd: update v44 -> v45 from a mirror folder (StartLibraryMirrorUpdate,
//           the path of the app's update-from-drive), wait for the re-index.
// MODE=after: restart, report everything again.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/library_update/bloc/library_update_bloc.dart';
import 'package:otzaria/library_update/mirror/library_mirror.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/search/seforim/seforim_backend.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/probe89.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/search/bloc/search_bloc.dart';
import 'package:flutter/foundation.dart';

const _mode = String.fromEnvironment('MODE');
const _out = String.fromEnvironment('OUT');
const _mirror = String.fromEnvironment('MIRROR');
const _marksJson = r'''[{"id": 3552, "title": "רלב\"ג ביאור המלות על התורה", "marks": [{"kind": "moved", "old": 6076, "new": 6075, "sel": "תקיימו אלו הדברים עם שהם כמו ע"}, {"kind": "fuzzy", "old": 6064, "new": 6063, "sel": "והיה כי יבאו עליך כל הדברים הא"}]}, {"id": 7617, "title": "דרכי תשובה - ד", "marks": [{"kind": "moved", "old": 1800, "new": 1801, "sel": "גון ביצה וכיוצא בה. ביאור הגר\""}, {"kind": "fuzzy", "old": 1688, "new": 1689, "sel": "(סז) וכן שאר בני מעיים. עי' בי"}]}, {"id": 3704, "title": "מנחת שי על תהלים", "marks": [{"kind": "moved", "old": 2310, "new": 2309, "sel": "והגימ\"ל רפויה ועיין מ\"ש מכלל"}]}, {"id": 3655, "title": "קיצור בעל הטורים על בראשית", "marks": [{"kind": "moved", "old": 263, "new": 268, "sel": "והוא עולה בחשבון יצחק וכן ארב"}, {"kind": "fuzzy", "old": 553, "new": 563, "sel": "ברכתך ב' במסורה ויקח ברכתך. על"}]}, {"id": 2853, "title": "מהרש\"א - חידושי אגדות על תמיד", "marks": [{"kind": "moved", "old": 21, "new": 24, "sel": "פרש״י בספר אינה אלא רנה של תור"}, {"kind": "fuzzy", "old": 22, "new": 25, "sel": "ת״ח מרבים שלום בעולם שנאמר וכל"}]}]''';

void _note(String s) {
  // ignore: avoid_print
  print('[S89] $s');
  File('$_out/log-$_mode.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<T> _await<T>(WidgetTester tester, Future<T> f,
    {Duration timeout = const Duration(minutes: 5)}) async {
  T? value;
  Object? error;
  var done = false;
  f.then((v) {
    value = v;
    done = true;
  }, onError: (Object e) {
    error = e;
    done = true;
  });
  await _waitUntil(tester, () => done, timeout: timeout);
  if (error != null) throw error!;
  return value as T;
}

String _diag() {
  final d = SeforimBackend.instance.collectDiagnostics(includeActiveElapsed: false)
    ..remove('load');
  return jsonEncode(d);
}

bool _indexIdle(BuildContext ctx) {
  final d = SeforimBackend.instance.collectDiagnostics(includeActiveElapsed: false);
  return d['library'] == 'open' &&
      d['libraryIndex'] == 'current' &&
      d['libraryJob'] == null &&
      ctx.read<IndexingBloc>().state is! IndexingInProgress;
}

Future<void> _waitIndex(WidgetTester tester, BuildContext ctx, String label,
    {Duration max = const Duration(minutes: 60)}) async {
  final t0 = DateTime.now();
  var last = '';
  var maxWrite = 0;
  var stable = 0;
  while (DateTime.now().difference(t0) < max) {
    await _pumpFor(tester, const Duration(seconds: 5));
    final d = _diag();
    final m = RegExp(r'"booksToWrite":(\d+)').firstMatch(d);
    if (m != null && int.parse(m.group(1)!) > maxWrite) maxWrite = int.parse(m.group(1)!);
    final short = d.replaceAll(RegExp(r'"libraryJobProgress":"[^"]*"'), '');
    if (short != last) {
      _note('INDEX $label t=${DateTime.now().difference(t0).inSeconds}s $d indexing=${ctx.read<IndexingBloc>().state.runtimeType}');
      last = short;
    }
    stable = _indexIdle(ctx) ? stable + 1 : 0;
    if (stable >= 6) break;
  }
  _note('INDEX $label done after ${DateTime.now().difference(t0).inSeconds}s maxBooksToWrite=$maxWrite final=${_diag()} indexing=${ctx.read<IndexingBloc>().state}');
}


const _book1 = 'קיצור בעל הטורים על בראשית';
const _book2 = 'בראשית';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('s89 $_mode', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    _note('mode=$_mode root=${await AppPaths.getDataRootPath()}');
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    final ctx = tester.element(find.byType(App));
    final upd = ctx.read<LibraryUpdateBloc>();
    final updLog = upd.stream.listen((s) {
      p89('upd.${s.status.name}');
      _note('UPDSTATE ${s.status.name} hasUpdate=${s.hasUpdate} changed=${s.changedBookIds.length} fullRefresh=${s.requiresFullIndexRefresh} err=${s.errorMessage}');
    });
    await _pumpFor(tester, const Duration(seconds: 15));

    if (_mode == 'v44') {
      await _waitIndex(tester, ctx, 'v44-build');
    }

    if (_mode == 'upd') {
      await _waitIndex(tester, ctx, 'before-update', max: const Duration(minutes: 20));
      final library = await _await(tester, DataRepository.instance.library);
      TextBook? byTitle(String t) {
        for (final b in library.getAllBooks()) {
          if (b is TextBook && b.title == t) return b;
        }
        return null;
      }
      final tabs = ctx.read<TabsBloc>();
      final search = SearchingTab('חיפוש', 'ויאמר משה');
      tabs.add(AddTab(search));
      await _pumpFor(tester, const Duration(seconds: 20));
      _note('SEARCH results=${search.searchBloc.state.results.length} total=${search.searchBloc.state.totalResults}');
      for (final t in [_book2, _book1]) {
        final b = byTitle(t);
        _note('BOOK $t found=${b != null} id=${b?.id}');
        if (b != null) tabs.add(AddTab(TextBookTab(book: b, index: 30)));
        await _pumpFor(tester, const Duration(seconds: 8));
      }
      _note('TABS ${tabs.state.tabs.map((t) => t.runtimeType).toList()} current=${tabs.state.currentTabIndex}');
      await _pumpFor(tester, const Duration(seconds: 10));
      final rebuilds = <String, int>{};
      final mirror = await _await(tester, LibraryMirror.open(_mirror));
      final started = Completer<bool>();
      p89Start();
      var counting = false;
      debugOnRebuildDirtyWidget = (e, _) {
        if (!counting) return;
        final k = e.widget.runtimeType.toString();
        rebuilds[k] = (rebuilds[k] ?? 0) + 1;
      };
      final swapSub = upd.stream.listen((s) {
        if (!counting && s.status.name == 'completed') counting = true;
      });
      final t0 = DateTime.now();
      upd.add(StartLibraryMirrorUpdate(mirror, started: started));
      _note('MIRROR started=${await _await(tester, started.future)}');
      await _waitUntil(tester, () {
        final s = upd.state;
        return !s.isBusy && s.status != LibraryUpdateStatus.checking;
      }, timeout: const Duration(minutes: 40));
      var s = upd.state;
      _note('UPDATE settled ${s.status.name} after ${DateTime.now().difference(t0).inSeconds}s');
      if (s.status == LibraryUpdateStatus.needsRouteChoice) {
        upd.add(const ConfirmHeavyDelta());
        await _waitUntil(tester, () {
          final s = upd.state;
          return !s.isBusy && s.status != LibraryUpdateStatus.checking;
        }, timeout: const Duration(minutes: 40));
      }
      s = upd.state;
      _note('UPDATE final ${s.status.name} hasUpdate=${s.hasUpdate} changed=${s.changedBookIds.length} fullRefresh=${s.requiresFullIndexRefresh} t=${DateTime.now().difference(t0).inSeconds}s');
      counting = true;
      // the first 60 s after the swap: what the app does while the user reads
      await _pumpFor(tester, const Duration(seconds: 60));
      final total = rebuilds.values.fold<int>(0, (a, b) => a + b);
      final top = (rebuilds.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).take(60).map((e) => '${e.key}\t${e.value}').toList();
      p89Dump('$_out/p89-60s.json', {'rebuildsTotal': total, 'rebuildsTop': top, 'search': search.searchBloc.state.results.length});
      _note('DUMP60 rebuilds=$total counts=${p89Counts.length}');
      await _waitIndex(tester, ctx, 'after-update');
      p89Dump('$_out/p89-all.json', {'rebuildsTotal': rebuilds.values.fold<int>(0, (a, b) => a + b)});
      debugOnRebuildDirtyWidget = null;
      await swapSub.cancel();
    }
    _note('FINAL index=${_diag()} indexing=${ctx.read<IndexingBloc>().state}');
    await updLog.cancel();
    _note('DONE');
  });
}
