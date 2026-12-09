// Local-only reproduction for #6715 (never committed).
// Real app + library v41 + personal books folder + attached library
// (link, mergeIntoLibrary). Opens Find (איתור) results of each source by
// tap and by Enter and logs what really happens.
// Run: flutter test integration_test/repro_6715_test.dart -d linux --dart-define=SHOTS_DIR=<dir>

import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/attached_libraries/models/attached_library.dart';
import 'package:otzaria/attached_libraries/repository/attached_libraries_repository.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/find_ref/bloc/find_ref_bloc.dart';
import 'package:otzaria/find_ref/bloc/find_ref_state.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'x');

void _note(String s) {
  // ignore: avoid_print
  print('[REPRO] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

String _src(Object? s) => s.toString();

String _tabInfo(TabsBloc tabs) {
  final st = tabs.state;
  final cur = st.tabs.isEmpty ? null : st.currentTab;
  String book = '-';
  if (cur != null) {
    try {
      final b = (cur as dynamic).book as Book;
      book = '${b.runtimeType} "${b.title}" source=${_src((b as dynamic).source)}';
    } catch (_) {
      book = 'n/a';
    }
  }
  return 'tabs=${st.tabs.length} current=${cur?.runtimeType} "${cur?.title}" book=$book';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('find-ref opens books (#6715)', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>('key-auto-index-update', false);
    await Settings.setValue<String>('key-settings-language', 'he');
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase paths lib=$libPath');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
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
    final ctx = tester.element(find.byType(Scaffold).first);
    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    // ---- personal books folder (added to the DB) ----
    final folders = ctx.read<CustomFoldersBloc>();
    if (!folders.state.folders.any((f) => f.path == '/root/personal_books')) {
      _note('adding personal folder');
      final t0 = DateTime.now();
      folders.add(const AddCustomFolder('/root/personal_books'));
      await _pumpFor(tester, const Duration(seconds: 2));
      final ok = await _waitUntil(
        tester,
        () => !folders.state.isSyncing,
        timeout: const Duration(minutes: 15),
      );
      _note(
        'personal scan ok=$ok in ${DateTime.now().difference(t0).inSeconds}s '
        'msg=${folders.state.message} err=${folders.state.error}',
      );
    }
    for (final f in folders.state.folders) {
      _note('custom folder ${f.path} addToDb=${f.addToDatabase}');
    }

    // ---- attached library (link + mergeIntoLibrary) ----
    final repo = AttachedLibrariesRepository.instance;
    const attachedPath = '/root/attached/otzarya-unofficial-books.db';
    var lib = repo.libraries.where((l) => l.path == attachedPath).firstOrNull;
    if (lib == null) {
      final r = await repo.importFile(
        attachedPath,
        mode: AttachedLibraryMode.link,
      );
      _note('attach ok=${r.isOk} problem=${r.problem}');
      lib = r.library;
    }
    if (lib != null &&
        lib.placement != AttachedLibraryPlacement.mergeIntoLibrary) {
      await repo.setPlacement(lib, AttachedLibraryPlacement.mergeIntoLibrary);
    }
    for (final l in repo.libraries) {
      _note(
        'attached slug=${l.slug} mode=${l.mode} placement=${l.placement} '
        'hidden=${l.hidden} status=${l.status}',
      );
    }
    await _pumpFor(tester, const Duration(seconds: 15));
    final library = await DataRepository.instance.library;
    final all = library.getAllBooks();
    final bySource = <String, int>{};
    for (final b in all) {
      final s = _src((b as dynamic).source);
      bySource[s] = (bySource[s] ?? 0) + 1;
    }
    _note('library books=${all.length} bySource=$bySource');
    for (final t in [
      'אורחות צדיקים',
      'מסילת ישרים',
      'מסילת ישרים מהדורה בלתי רשמית',
      'שערי תשובה המבואר',
      'ספר אישי לבדיקה',
    ]) {
      final m = all.where((b) => b.title == t).map(
        (b) => '${b.runtimeType}/${_src((b as dynamic).source)}/id=${(b as dynamic).id}',
      );
      _note('tree "$t": ${m.toList()}');
    }

    Future<void> openDialog() async {
      final nav = find.text('איתור');
      String diag() {
        final texts = <String>[
          for (final e in find.byType(Text).evaluate())
            if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
        ];
        return 'barriers=${find.byType(ModalBarrier).evaluate().length} '
            'dialogs=${find.byType(Dialog).evaluate().length} '
            'findDlg=${find.byType(FindRefDialog).evaluate().length} '
            'texts=${texts.take(40).toList()}';
      }
      _note('nav "איתור" found=${nav.evaluate().length} center=${tester.getCenter(nav.first)} ${diag()}');
      await tester.tap(nav.first);
      await _pumpFor(tester, const Duration(seconds: 3));
      if (find.byType(FindRefDialog).evaluate().isEmpty) {
        _note('no dialog after tap: ${diag()}');
        final item = find.ancestor(of: nav.first, matching: find.byType(NavRailItem));
        _note('NavRailItem ancestors=${item.evaluate().length}; calling its onTap');
        (item.evaluate().first.widget as NavRailItem).onTap();
        await _pumpFor(tester, const Duration(seconds: 3));
        _note('after onTap: ${diag()}');
      }
      final opened = await _waitUntil(
        tester,
        () => find.byType(FindRefDialog).evaluate().isNotEmpty,
        timeout: const Duration(seconds: 30),
      );
      await _pumpFor(tester, const Duration(seconds: 1));
      _note(
        'dialog opened=$opened editable=${find.descendant(of: find.byType(FindRefDialog), matching: find.byType(EditableText)).evaluate().length}',
      );
    }

    Future<List<String>> typeAndWait(String q) async {
      final field = find.descendant(
        of: find.byType(FindRefDialog),
        matching: find.byType(EditableText),
      );
      await tester.enterText(field.first, q);
      FindRefBloc bloc() =>
          tester.element(find.byType(FindRefDialog)).read<FindRefBloc>();
      final ok = await _waitUntil(tester, () {
        final s = bloc().state;
        return s is FindRefSuccess && s.query == q;
      }, timeout: const Duration(seconds: 60));
      await _pumpFor(tester, const Duration(seconds: 2));
      final s = bloc().state;
      final out = <String>[];
      if (s is FindRefSuccess) {
        for (final r in s.refs.take(12)) {
          out.add(
            '"${r.reference}" title="${r.title}" source=${_src(r.source)} '
            'bookId=${r.bookId} seg=${r.segment} pdf=${r.isPdf}',
          );
        }
      }
      _note('query "$q" success=$ok state=${s.runtimeType} refs=${s is FindRefSuccess ? s.refs.length : -1}');
      for (var i = 0; i < out.length; i++) {
        _note('  [$i] ${out[i]}');
      }
      return out;
    }

    List<Element> tiles() => find
        .descendant(
          of: find.byType(FindRefDialog),
          matching: find.byType(ListTile),
        )
        .evaluate()
        .toList();

    Future<void> check(String label) async {
      final closed = await _waitUntil(
        tester,
        () => find.byType(FindRefDialog).evaluate().isEmpty,
        timeout: const Duration(seconds: 15),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('RESULT $label dialogClosed=$closed ${_tabInfo(tabs)}');
      if (!closed) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    const queries = [
      'אורחות צדיקים',
      'מסילת ישרים',
      'שערי תשובה המבואר',
      'ספר אישי לבדיקה',
      'ברכות ב',
      'קובץ אישי 0007',
    ];
    for (final q in const bool.fromEnvironment('SKIP_MAIN') ? const <String>[] : queries) {
      // click on each of the first rows (up to 4)
      await openDialog();
      final rows = await typeAndWait(q);
      final n = rows.length < 4 ? rows.length : 4;
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 1));
      for (var i = 0; i < n; i++) {
        await openDialog();
        await typeAndWait(q);
        final t = tiles();
        final tile = i < t.length ? t[i].widget as ListTile : null;
        _note('tap q="$q" row=$i tiles=${t.length} onTap=${tile?.onTap != null}');
        if (tile == null) {
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          continue;
        }
        await tester.tap(find.byWidget(tile));
        await check('tap q="$q" row=$i ${rows[i]}');
      }
      // Enter
      await openDialog();
      await typeAndWait(q);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await _pumpFor(tester, const Duration(milliseconds: 300));
      if (find.byType(FindRefDialog).evaluate().isNotEmpty) {
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      }
      await check('enter q="$q"');
    }
    // ---- as in the report: a split-view TextBookTab of a non-official book is
    // current; open results WITHOUT closing it first ----
    final attachedOpen = all.whereType<TextBook>().firstWhere(
      (b) => b.title == 'שערי תשובה המבואר',
    );
    Future<void> withOpenTab(String q, int row) async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      tabs.add(
        AddTab(
          TextBookTab(
            book: attachedOpen,
            index: 5,
            commentators: const [],
            splitedView: true,
          ),
        ),
      );
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
      await _pumpFor(tester, const Duration(seconds: 4));
      _note('before open: ${_tabInfo(tabs)}');
      await openDialog();
      final rows = await typeAndWait(q);
      final t = tiles();
      final tile = row < t.length ? t[row].widget as ListTile : null;
      if (tile == null) {
        _note('no tile $row');
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        return;
      }
      await tester.tap(find.byWidget(tile));
      final closed = await _waitUntil(
        tester,
        () => find.byType(FindRefDialog).evaluate().isEmpty,
        timeout: const Duration(seconds: 15),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      _note(
        'RESULT withOpenSplitTab q="$q" row=$row ${row < rows.length ? rows[row] : ''} '
        'dialogClosed=$closed screen=${ctx.read<NavigationBloc>().state.currentScreen} ${_tabInfo(tabs)}',
      );
      if (!closed) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
    }

    await withOpenTab('ברכות ב', 0);
    await withOpenTab('מסילת ישרים', 0);
    await withOpenTab('מסילת ישרים', 1);
    await withOpenTab('מסילת ישרים', 2);
    await withOpenTab('שערי תשובה המבואר', 0);
    await withOpenTab('ספר אישי לבדיקה', 0);
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
