// Local-only smoke harness for smoke0101c (never committed to the app).
// Real app (Linux, Xvfb, library v44). One action per merged PR, through the
// app's own blocs / repositories in the running app, and errors.txt before /
// after. Run: flutter test integration_test/smoke0101_test.dart -d linux
//   --dart-define=OUT=<dir>

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/personal_notes/models/pdf_note_anchor.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';

import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/find_ref/bloc/find_ref_bloc.dart';
import 'package:otzaria/find_ref/bloc/find_ref_state.dart';
import 'package:otzaria/core/windowing/window_opener.dart';
import 'package:otzaria/settings/dialogs/settings_reset_flow.dart';
import 'package:otzaria/settings/widgets/back_to_reading_item.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';

const _out = String.fromEnvironment('OUT');

void _note(String s) {
  // ignore: avoid_print
  print('[SMOKE] $s');
  File('$_out/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

void _res(String pr, bool? ok, String what) {
  final v = ok == null ? 'INFO' : (ok ? 'PASS' : 'FAIL');
  _note('RESULT\t$pr\t$v\t$what');
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<T> _await<T>(WidgetTester tester, Future<T> f) async {
  T? value;
  Object? error;
  var done = false;
  f.then(
    (v) {
      value = v;
      done = true;
    },
    onError: (Object e) {
      error = e;
      done = true;
    },
  );
  await _waitUntil(tester, () => done, timeout: const Duration(minutes: 2));
  if (error != null) throw error!;
  return value as T;
}


int _flutterErrors = 0;

Map<String, int> _types(Iterable<String> names) {
  final want = names.toSet();
  final out = <String, int>{for (final n in want) n: 0};
  for (final w in find.byWidgetPredicate((_) => true).evaluate()) {
    final n = w.widget.runtimeType.toString();
    if (want.contains(n)) out[n] = out[n]! + 1;
  }
  return out;
}

Map<String, int> _typesLike(List<String> parts) {
  final out = <String, int>{};
  for (final w in find.byWidgetPredicate((_) => true).evaluate()) {
    final n = w.widget.runtimeType.toString();
    if (parts.any(n.contains)) out[n] = (out[n] ?? 0) + 1;
  }
  return out;
}

List<String> _textsUnder(String typeName, {int max = 12}) {
  final roots = find.byWidgetPredicate((w) => w.runtimeType.toString() == typeName).evaluate();
  if (roots.isEmpty) return const ['<none>'];
  final out = <String>[];
  void visit(Element e) {
    if (out.length >= max) return;
    final w = e.widget;
    String? t;
    if (w is Text) t = w.data ?? w.textSpan?.toPlainText();
    if (w is RichText) t = w.text.toPlainText();
    if (t != null && t.trim().isNotEmpty) {
      out.add(t.length > 60 ? t.substring(0, 60) : t);
    }
    e.visitChildren(visit);
  }
  visit(roots.first);
  return out;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('smoke0101c', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _flutterErrors++;
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    final errFile = File(ErrorLogFile.resolvePath());
    final errStart = errFile.existsSync() ? errFile.lengthSync() : 0;
    _note('lib=$libPath errors=${errFile.path} size0=$errStart');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    await windowManager.setSize(const Size(1400, 900));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note(
      'rail ${[
        for (final l in ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הרחבות', 'הגדרות', 'Library', 'Settings']) '$l=${find.text(l).evaluate().length}',
      ]}',
    );

    Future<void> guard(String pr, Future<void> Function() body) async {
      final e0 = _flutterErrors;
      try {
        await body();
      } catch (e, st) {
        _res(pr, false, 'EXCEPTION $e ${st.toString().split('\n').take(3).join(' | ')}');
      }
      if (_flutterErrors != e0) {
        _res(pr, false, '${_flutterErrors - e0} FLUTTER ERROR during this check');
      }
    }

    final library = await _await(tester, DataRepository.instance.library);
    TextBook? bookByTitle(String t) {
      for (final b in library.getAllBooks()) {
        if (b is TextBook && b.title == t) return b;
      }
      return null;
    }

    final tabs = ctx.read<TabsBloc>();
    Future<void> closeAll() async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }


    Future<void> escapes() async {
      for (var i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 500));
      }
    }

    final genesis = bookByTitle('בראשית');
    final nav = ctx.read<NavigationBloc>();

    // ---------- #8678: library tree, folder open + arrow keys ----------
    await guard('#8678 library tree', () async {
      await closeAll();
      SidePanelsController.current.open(SidePanel.library);
      await _pumpFor(tester, const Duration(seconds: 5));
      final before = find.byWidgetPredicate((_) => true).evaluate().length;
      final folder = find.textContaining(RegExp('^תנ.?ך'));
      _note('  library: texts=${_textsUnder('LibraryPanel', max: 25)}');
      _note('  library: panel=${SidePanelsController.current.panel} folderTexts=${folder.evaluate().length} ${_typesLike(['LibraryPanel', 'LibraryTree'])}');
      if (folder.evaluate().isEmpty) throw StateError('no תנ"ך folder');
      await tester.tap(folder.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 3));
      final torah = find.text('תורה').evaluate().length;
      for (var i = 0; i < 4; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await _pumpFor(tester, const Duration(milliseconds: 400));
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await _pumpFor(tester, const Duration(milliseconds: 600));
      final after = find.byWidgetPredicate((_) => true).evaluate().length;
      _note('  library: after opening תנ"ך: "תורה" texts=$torah elements $before -> $after');
      _res('#8678 library tree', torah > 0, 'library panel, open the folder תנ"ך, arrows down/up');
      await escapes();
    });

    // ---------- #8678: find-ref typing ----------
    await guard('#8678 find-ref typing', () async {
      await closeAll();
      SidePanelsController.current.open(SidePanel.findRef);
      await _pumpFor(tester, const Duration(seconds: 4));
      final field = find.byType(TextField);
      _note('  findRef: panel=${SidePanelsController.current.panel} fields=${field.evaluate().length}');
      if (field.evaluate().isEmpty) throw StateError('no field');
      var text = '';
      final counts = <String>[];
      for (final ch in 'בראשית א ב'.split('')) {
        text += ch;
        await tester.enterText(field.first, text);
        await _pumpFor(tester, const Duration(milliseconds: 700));
        FindRefBloc? bloc;
        try {
          bloc = tester.element(field.first).read<FindRefBloc>();
        } catch (_) {}
        final st = bloc?.state;
        counts.add('"$text":${st is FindRefSuccess ? st.refs.length : st.runtimeType}');
      }
      await _pumpFor(tester, const Duration(seconds: 3));
      final bloc = tester.element(field.first).read<FindRefBloc>();
      final st = bloc.state;
      final refs = st is FindRefSuccess ? st.refs : const [];
      final first = refs.isEmpty ? null : refs.first;
      _note('  findRef: $counts first=${first?.toString().substring(0, (first.toString().length).clamp(0, 160))}');
      _res('#8678 find-ref typing', refs.isNotEmpty && first.toString().contains('בראשית'), 'typing "בראשית א ב" letter by letter gives results, first is בראשית');
      await escapes();
    });

    // ---------- #8678: bookmarks add / remove, history remove ----------
    await guard('#8678 bookmarks', () async {
      if (genesis == null) throw StateError('no בראשית');
      final bm = ctx.read<BookmarkBloc>();
      final n0 = bm.state.bookmarks.length;
      final ok = await _await(tester, bm.addBookmarkAndSave(ref: 'בראשית א, ג (עשן)', book: genesis, index: 3));
      await _pumpFor(tester, const Duration(seconds: 1));
      final n1 = bm.state.bookmarks.length;
      final idx = bm.state.bookmarks.indexWhere((b) => b.ref == 'בראשית א, ג (עשן)');
      final removed = idx >= 0 && await _await(tester, bm.removeBookmarkAndSave(idx));
      await _pumpFor(tester, const Duration(seconds: 1));
      final n2 = bm.state.bookmarks.length;
      _note('  bookmarks: $n0 -> add($ok) $n1 -> remove($removed) $n2');
      _res('#8678 bookmarks', ok && n1 == n0 + 1 && n2 == n0, 'add a bookmark and remove it');
    });
    await guard('#8678 history', () async {
      if (genesis == null) throw StateError('no בראשית');
      await closeAll();
      final hist = ctx.read<HistoryBloc>();
      final tab = TextBookTab(book: genesis, index: 5);
      tabs.add(AddTab(tab));
      await _pumpFor(tester, const Duration(seconds: 5));
      hist.add(AddHistory(tab));
      hist.add(FlushHistory());
      await _pumpFor(tester, const Duration(seconds: 3));
      final n1 = hist.state.history.length;
      final i = hist.state.history.indexWhere((b) => b.book.title == 'בראשית');
      if (i >= 0) hist.add(RemoveHistory(i, bookmark: hist.state.history[i]));
      await _pumpFor(tester, const Duration(seconds: 3));
      final n2 = hist.state.history.length;
      _note('  history: after add=$n1 index=$i after remove=$n2');
      _res('#8678 history', i >= 0 && n2 == n1 - 1, 'a history entry of בראשית is added and removed');
    });

    // ---------- #8678: 40 tabs, switch through them ----------
    await guard('#8678 40 tabs', () async {
      if (genesis == null) throw StateError('no בראשית');
      await closeAll();
      for (var i = 0; i < 40; i++) {
        tabs.add(AddTab(TextBookTab(book: genesis, index: i * 3)));
      }
      await _pumpFor(tester, const Duration(seconds: 10));
      final n = tabs.state.tabs.length;
      for (var i = n - 1; i >= 0; i -= 3) {
        tabs.add(SetCurrentTab(i));
        await _pumpFor(tester, const Duration(milliseconds: 300));
      }
      _note('  40 tabs: open=$n current=${tabs.state.currentTabIndex}');
      _res('#8678 40 tabs', n == 40, '40 tabs of בראשית, switching through them');
      await closeAll();
    });

    // ---------- #8621: back to reading, wide and narrow ----------
    for (final size in [const Size(1400, 900), const Size(700, 900)]) {
      final label = size.width > 1000 ? 'wide' : 'narrow';
      for (final target in ['book', 'search']) {
        await guard('#8621 $label $target', () async {
          await closeAll();
          await windowManager.setSize(size);
          await _pumpFor(tester, const Duration(seconds: 2));
          if (target == 'book') {
            tabs.add(AddTab(TextBookTab(book: genesis!, index: 2)));
          } else {
            tabs.add(AddTab(SearchingTab('בראשית', null)));
          }
          await _pumpFor(tester, const Duration(seconds: 4));
          nav.add(const NavigateToScreen(Screen.settings));
          await _pumpFor(tester, const Duration(seconds: 4));
          final inSettings = nav.state.currentScreen;
          final item = find.byType(BackToReadingItem);
          final text = find.text('חזרה לקריאה');
          final backIcon = find.byIcon(FluentIcons.arrow_left_24_regular);
          _note('  #8621 $label $target: screen=$inSettings item=${item.evaluate().length} text=${text.evaluate().length} arrowIcons=${backIcon.evaluate().length} size=${await windowManager.getSize()}');
          final tapTarget = item.evaluate().isNotEmpty ? item.first : (text.evaluate().isNotEmpty ? text.first : (backIcon.evaluate().isNotEmpty ? backIcon.first : null));
          if (tapTarget == null) throw StateError('no back-to-reading control');
          await tester.tap(tapTarget, warnIfMissed: true);
          await _pumpFor(tester, const Duration(seconds: 3));
          final want = target == 'book' ? Screen.reading : Screen.search;
          _note('  #8621 $label $target: after tap screen=${nav.state.currentScreen}');
          _res('#8621 $label $target', inSettings == Screen.settings && nav.state.currentScreen == want, 'settings -> "חזרה לקריאה" returns to $want');
        });
      }
    }
    await windowManager.setSize(const Size(1400, 900));
    await _pumpFor(tester, const Duration(seconds: 2));

    // ---------- a second window ----------
    await guard('second window', () async {
      await closeAll();
      final views0 = WidgetsBinding.instance.platformDispatcher.views.length;
      final opened = await _await(tester, WindowOpener.current.openEmptyWindow());
      await _pumpFor(tester, const Duration(seconds: 8));
      final views1 = WidgetsBinding.instance.platformDispatcher.views.length;
      final apps = find.byType(App).evaluate().length;
      final mains = _typesLike(['MainWindowScreen']);
      _note('  second window: opened=$opened views $views0 -> $views1 apps=$apps $mains');
      // a book in the first window while the second is open
      tabs.add(AddTab(TextBookTab(book: genesis!, index: 1)));
      await _pumpFor(tester, const Duration(seconds: 5));
      _note('  second window: first window tabs=${tabs.state.tabs.length}');
      _res('second window', opened && views1 == views0 + 1, 'Ctrl+Alt+N path (WindowOpener.openEmptyWindow) opens a second view');
    });

    // ---------- #8673: settings reset on the copy of the data folder of this run ----------
    await guard('#8673 reset', () async {
      await closeAll();
      final sb = ctx.read<SettingsBloc>();
      final bm = ctx.read<BookmarkBloc>();
      await _await(tester, bm.addBookmarkAndSave(ref: 'בראשית א, ד (איפוס)', book: genesis!, index: 4));
      await Settings.setValue<String>('sz:smoke0101c', 'keep');
      sb.add(UpdateFontFamily('Noto Sans Hebrew'));
      await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
      await _pumpFor(tester, const Duration(seconds: 3));
      final bms0 = bm.state.bookmarks.length;
      final font0 = sb.state.fontFamily;
      _note('  reset: before font="$font0" bookmarks=$bms0 sz=${Settings.getValue<String>('sz:smoke0101c')} autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}');
      File('$_out/ready_reset.txt').writeAsStringSync('ok');
      final anchor = tester.element(find.byType(Scaffold).first);
      unawaited(SettingsResetFlow.run(anchor));
      await _pumpFor(tester, const Duration(seconds: 3));
      final confirm = find.text('אפס הגדרות');
      _note('  reset: dialog confirm buttons=${confirm.evaluate().length} texts=${find.text('לאפס את ההגדרות?').evaluate().length}');
      if (confirm.evaluate().isEmpty) throw StateError('no confirm dialog');
      await tester.tap(confirm.last);
      await _pumpFor(tester, const Duration(seconds: 15));
      final without = find.text('אפס בלי גיבוי');
      if (without.evaluate().isNotEmpty) _note('  reset: backup failed dialog shown');
      await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
      await _pumpFor(tester, const Duration(seconds: 10));
      final ctx2 = tester.element(find.byType(App));
      final sb2 = ctx2.read<SettingsBloc>();
      final bm2 = ctx2.read<BookmarkBloc>();
      await _pumpFor(tester, const Duration(seconds: 3));
      final kept = bm2.state.bookmarks.where((b) => b.ref == 'בראשית א, ד (איפוס)').length;
      _note('  reset: after font="${sb2.state.fontFamily}" bookmarks=${bm2.state.bookmarks.length} keptBookmark=$kept sz=${Settings.getValue<String>('sz:smoke0101c')} tour=${Settings.getValue<String>(TourSteps.statusKey)}');
      _res('#8673 reset', sb2.state.fontFamily != 'Noto Sans Hebrew' && kept == 1 && Settings.getValue<String>('sz:smoke0101c') == 'keep', 'font back to default, bookmark and "שמור וזכור" key kept');
      for (final t in ['דלג — אגלה לבד']) {
        if (find.text(t).evaluate().isNotEmpty) {
          await tester.tap(find.text(t).first);
          await _pumpFor(tester, const Duration(seconds: 2));
        }
      }
      final i = bm2.state.bookmarks.indexWhere((b) => b.ref == 'בראשית א, ד (איפוס)');
      if (i >= 0) await _await(tester, bm2.removeBookmarkAndSave(i));
    });

    await _pumpFor(tester, const Duration(seconds: 3));
    final errEnd = errFile.existsSync() ? errFile.lengthSync() : 0;
    var added = '';
    if (errEnd > errStart) {
      final raf = errFile.openSync();
      raf.setPositionSync(errStart);
      added = const Utf8Decoder(allowMalformed: true).convert(raf.readSync(errEnd - errStart));
      raf.closeSync();
    }
    _note('errors.txt size $errStart -> $errEnd flutterErrors=$_flutterErrors');
    for (final l in added.split('\n').where((l) => l.trim().isNotEmpty).take(40)) {
      _note('  ERRLINE ${l.length > 300 ? l.substring(0, 300) : l}');
    }
    final entries = added.split('=== ').where((e) => e.trim().isNotEmpty).toList();
    final other = entries.where((e) => !(e.startsWith('Library Update Error (checkForUpdate)') && e.contains('releases: 403'))).toList();
    _note('errors.txt entries=${entries.length} otherThanProxy403=${other.length}');
    _res('errors.txt', other.isEmpty, 'no new errors.txt entry except the library update check that the proxy blocks (403)');
    File('$_out/finished.txt').writeAsStringSync('ok');
  });
}
