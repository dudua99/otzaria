// Local-only harness for firstup0101 (never committed to the app).
// MODE=create: run on 0.9.98.3, make user data through the app's own blocs.
// MODE=check : run on dev over the same data folder, report what it sees.
// flutter test integration_test/firstup_test.dart -d linux
//   --dart-define=MODE=create|check --dart-define=OUT=<dir>

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/bookmarks/models/bookmark.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/data/data_providers/tantivy_data_provider.dart';
import 'package:otzaria/widgets/feedback/indexing_warning.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/history/bloc/history_state.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';

const _mode = String.fromEnvironment('MODE');
const _out = String.fromEnvironment('OUT');

void _note(String s) {
  // ignore: avoid_print
  print('[FIRSTUP] $s');
  File('$_out/log-$_mode.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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

// Settings a user of 0.9.98.3 may have changed (raw keys, so the same file
// compiles on both versions; some were removed on dev on purpose).
const _settings = <String, Object>{
  'key-dark-mode': true,
  'key-font-size': 31.0,
  'key-show-teamim': false,
  'key-default-nikud': false,
  'key-copy-with-headers': 'none',
  'key-pin-sidebar': true,
  'key-library-view-mode': 'grid',
  'key-library-show-preview': false,
  'key-restore-all-windows': false,
  'key-talmud-bavli-open-format': 'pdf',
};

const _books = ['בראשית', 'ברכות', 'משנה ברכות', 'רש"י על בראשית'];

Set<String> _screenTexts() {
  final out = <String>{};
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = (w.data ?? w.textSpan?.toPlainText() ?? '').trim();
    if (s.isNotEmpty && s.length < 300) out.add(s.replaceAll('\n', ' '));
  }
  for (final e in find.byType(RichText).evaluate()) {
    final s = (e.widget as RichText).text.toPlainText().trim();
    if (s.isNotEmpty && s.length < 300) out.add(s.replaceAll('\n', ' '));
  }
  return out;
}

void _dumpOverlays(String when) {
  for (final t in [SnackBar, AlertDialog, Dialog, MaterialBanner]) {
    final n = find.byType(t).evaluate().length;
    if (n > 0) _note('OVERLAY $when $t x$n');
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('firstup $_mode', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    final errFile = File(ErrorLogFile.resolvePath());
    final errStart = errFile.existsSync() ? errFile.lengthSync() : 0;
    final libPath = await AppPaths.getLibraryPath();
    _note('mode=$_mode lib=$libPath index=${await AppPaths.getIndexPath()} errors=${errFile.path} size0=$errStart');
    final ctx = tester.element(find.byType(App));
    // blocs may be created lazily: create them now so they load from disk
    ctx.read<BookmarkBloc>();
    ctx.read<HistoryBloc>();
    ctx.read<WorkspaceBloc>();
    ctx.read<PluginSystemBloc>();

    // Everything visible during the first 20 s after start (messages).
    final seen = <String>{};
    for (var i = 0; i < 20; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
      _dumpOverlays('t=${i + 1}s');
      for (final s in _screenTexts()) {
        if (seen.add(s)) _note('TEXT t=${i + 1}s: $s');
      }
    }
    _note('indexing=${ctx.read<IndexingBloc>().state.runtimeType}');

    final library = await _await(tester, DataRepository.instance.library);
    TextBook? bookByTitle(String t) {
      for (final b in library.getAllBooks()) {
        if (b is TextBook && b.title == t) return b;
      }
      return null;
    }

    final notesRepo = PersonalNotesRepository();

    if (_mode == 'hist') {
      // second start of the old version: history entries, as closing books makes them
      final books = [for (final t in _books) bookByTitle(t)].whereType<TextBook>().toList();
      final hist = ctx.read<HistoryBloc>();
      hist.add(
        BulkAddHistory([
          for (var i = 0; i < books.length; i++)
            Bookmark(ref: '${books[i].title} היסטוריה ${i + 1}', book: books[i], index: 20 + i),
        ]),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      hist.add(FlushHistory());
      await _pumpFor(tester, const Duration(seconds: 3));
    }

    if (_mode == 'create') {
      await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
      for (final e in _settings.entries) {
        final v = e.value;
        if (v is bool) await Settings.setValue<bool>(e.key, v);
        if (v is double) await Settings.setValue<double>(e.key, v);
        if (v is String) await Settings.setValue<String>(e.key, v);
      }
      final books = [for (final t in _books) bookByTitle(t)].whereType<TextBook>().toList();
      _note('books found: ${books.map((b) => b.title).toList()}');
      final tabs = ctx.read<TabsBloc>();
      for (var i = 0; i < books.length; i++) {
        tabs.add(AddTab(TextBookTab(book: books[i], index: 5 + i * 3)));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      tabs.add(const SaveTabs());
      await _pumpFor(tester, const Duration(seconds: 2));

      final bm = ctx.read<BookmarkBloc>();
      for (var i = 0; i < books.length && i < 3; i++) {
        final ok = await _await(
          tester,
          bm.addBookmarkAndSave(
            ref: '${books[i].title} סימנייה ${i + 1}',
            book: books[i],
            index: 7 + i,
            label: i == 0 ? 'תווית שלי' : null,
          ),
        );
        _note('bookmark ${books[i].title} saved=$ok');
      }

      final hist = ctx.read<HistoryBloc>();
      for (final t in tabs.state.tabs) {
        hist.add(AddHistory(t));
      }
      // closing a tab is how a user makes history
      tabs.add(RemoveTab(tabs.state.tabs.last));
      await _pumpFor(tester, const Duration(seconds: 3));
      hist.add(FlushHistory());
      await _pumpFor(tester, const Duration(seconds: 3));

      final ws = ctx.read<WorkspaceBloc>();
      ws.add(
        AddWorkspace(
          name: 'שולחן בדיקה',
          tabs: [
            for (final b in books.take(2)) TextBookTab(book: b, index: 11),
          ],
          currentTabIndex: 1,
        ),
      );
      await _pumpFor(tester, const Duration(seconds: 3));

      for (var i = 0; i < books.length && i < 2; i++) {
        final key = personalNotesBookKey(books[i]);
        final r = await _await(
          tester,
          notesRepo.addNote(
            bookId: key,
            lineNumber: 3 + i,
            content: 'הערה ${i + 1} מגרסה ישנה',
            contentPlain: 'הערה ${i + 1} מגרסה ישנה',
            contentFormat: PersonalNoteContentFormat.values.first,
          ),
        );
        _note('note on $key -> ${r.length} notes');
      }

      // A plugin installed from a local file.
      final dir = Directory('$_out/plugin')..createSync(recursive: true);
      final manifest = {
        'schemaVersion': 1,
        'id': 'test.firstup',
        'name': 'תוסף בדיקה',
        'version': '1.0.0',
        'description': 'firstup0101',
        'author': 'firstup',
        'entrypoint': 'index.html',
        'permissions': <String>[],
      };
      final a = Archive()
        ..addFile(ArchiveFile.string('manifest.json', jsonEncode(manifest)))
        ..addFile(
          ArchiveFile.string(
            'index.html',
            '<!doctype html><html><body>firstup</body></html>',
          ),
        );
      final zip = File('${dir.path}/test.otzplugin')
        ..writeAsBytesSync(ZipEncoder().encode(a)!);
      final ps = ctx.read<PluginSystemBloc>();
      ps.add(InstallPluginRequested(zip.path, isUserInitiated: true));
      await _waitUntil(
        tester,
        () => ps.state is! PluginSystemLoading,
        timeout: const Duration(seconds: 30),
      );
      await _pumpFor(tester, const Duration(seconds: 3));
      final st = ps.state;
      _note('plugin state after install request: ${st.runtimeType}');
      if (st is PluginSystemInstallRequiresPermissions) {
        ps.add(ConfirmPluginInstall(st.tempDirPath, st.manifest, const {}));
        await _pumpFor(tester, const Duration(seconds: 5));
      }
      ps.add(const PinPluginToNavRailRequested('test.firstup'));
      await _pumpFor(tester, const Duration(seconds: 3));
      _note('plugin state final: ${ps.state.runtimeType}');
      // close any dialog that the install opened
      for (var i = 0; i < 3; i++) {
        final nav = Navigator.maybeOf(tester.element(find.byType(Scaffold).first), rootNavigator: true);
        if (nav?.canPop() ?? false) nav!.pop();
        await _pumpFor(tester, const Duration(milliseconds: 500));
      }
      tabs.add(const SaveTabs());
      await _pumpFor(tester, const Duration(seconds: 3));
      // let the old version finish its index, as a real user's would be
      final t0 = DateTime.now();
      while (ctx.read<IndexingBloc>().state.runtimeType.toString() == 'IndexingInProgress' &&
          DateTime.now().difference(t0) < const Duration(minutes: 25)) {
        await _pumpFor(tester, const Duration(seconds: 10));
      }
      _note('indexing after wait ${DateTime.now().difference(t0).inSeconds}s: ${ctx.read<IndexingBloc>().state.runtimeType}');
    }

    Future<void> searchUi(String label) async {
      try {
        SidePanelsController.current.openSearch();
        await _pumpFor(tester, const Duration(seconds: 3));
        _note('SEARCH $label panel: containers=${find.byType(IndexingWarningContainer).evaluate().length} '
            'warning=${find.byType(IndexingWarning).evaluate().length}');
        final before = _screenTexts();
        final all = find.byType(EditableText);
        final focused = [
          for (final e in all.evaluate())
            if ((e.widget as EditableText).focusNode.hasFocus) e,
        ];
        _note('SEARCH $label: fields=${all.evaluate().length} focused=${focused.length}');
        if (focused.isEmpty) return;
        await tester.enterText(find.byWidget(focused.first.widget), 'בראשית ברא');
        await _pumpFor(tester, const Duration(milliseconds: 500));
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await _pumpFor(tester, const Duration(seconds: 6));
        for (final t in _screenTexts().difference(before).take(40)) {
          _note('SEARCH $label TEXT: $t');
        }
        _dumpOverlays('search $label');
        final prov = TantivyDataProvider.instance;
        _note('SEARCH $label widgets: IndexingWarning=${find.byType(IndexingWarning).evaluate().length} '
            'container=${find.byType(IndexingWarningContainer).evaluate().length} '
            'providerInit=${prov.isInitialized.value} indexedBooks=${prov.indexedFilePaths.length} '
            'deferred=${prov.isIndexingDeferred.value} indexing=${ctx.read<IndexingBloc>().state.runtimeType}');
        if (_mode == 'check3' || _mode == 'check4') {
          for (final t in _screenTexts()) {
            _note('SEARCH $label ALL: $t');
          }
        }
      } catch (e) {
        _note('SEARCH $label EXCEPTION $e');
      }
    }

    if (_mode == 'check3' || _mode == 'check4') {
      await searchUi('during-index');
      await _pumpFor(tester, const Duration(seconds: 20));
      await searchUi('during-index-2');
    }

    if (_mode == 'check2') {
      await searchUi('during-index');
      final t0 = DateTime.now();
      while (ctx.read<IndexingBloc>().state.runtimeType.toString() == 'IndexingInProgress' &&
          DateTime.now().difference(t0) < const Duration(minutes: 30)) {
        await _pumpFor(tester, const Duration(seconds: 10));
        for (final s in _screenTexts()) {
          if (!s.startsWith('התקדמות') && !RegExp(r'^\d+%$').hasMatch(s) && seen.add(s)) {
            _note('TEXT during-index: $s');
          }
        }
      }
      _note('indexing after wait ${DateTime.now().difference(t0).inSeconds}s: ${ctx.read<IndexingBloc>().state.runtimeType}');
      await searchUi('after-index');
    }

    // ---------- report (both modes) ----------
    for (final k in [..._settings.keys, TourSteps.statusKey, 'key-default-sidebar-open']) {
      _note('SETTING $k = ${Settings.getValue<Object>(k)}');
    }
    final tabsState = ctx.read<TabsBloc>().state;
    _note('TABS n=${tabsState.tabs.length} current=${tabsState.currentTabIndex}');
    for (final t in tabsState.tabs) {
      final extra = t is TextBookTab ? ' index=${t.index}' : '';
      _note('TAB ${t.runtimeType} "${t.title}"$extra');
    }
    final wsState = ctx.read<WorkspaceBloc>().state;
    for (final w in wsState.workspaces) {
      _note('WORKSPACE "${w.name}" tabs=${w.tabs.map((t) => t.title).toList()} active=${w.activeTabIndex}');
    }
    final bms = ctx.read<BookmarkBloc>().state;
    _note('BOOKMARKS n=${bms.bookmarks.length} groups=${bms.groups.length}');
    for (final b in bms.bookmarks) {
      _note('BOOKMARK "${b.ref}" book="${b.book.title}" index=${b.index} label=${b.label}');
    }
    final hs = ctx.read<HistoryBloc>().state;
    _note('HISTORY state=${hs.runtimeType} n=${hs is HistoryState ? hs.history.length : -1}');
    for (final h in hs.history) {
      _note('HISTORY-ITEM "${h.ref}" book="${h.book.title}" index=${h.index}');
    }
    final withNotes = await _await(tester, notesRepo.listBooksWithNotes());
    _note('NOTES books=${withNotes.length}');
    for (final info in withNotes) {
      final list = await _await(tester, notesRepo.loadStoredNotes(info.bookId));
      for (final n in list) {
        _note('NOTE ${info.bookId} line=${n.lineNumber} "${n.contentPlain}"');
      }
    }
    final ps = ctx.read<PluginSystemBloc>().state;
    if (ps is PluginSystemLoaded) {
      for (final p in ps.plugins) {
        _note('PLUGIN ${p.manifest.id} v=${p.manifest.version} enabled=${p.enabled} rail=${p.pinnedToNavRail}');
      }
    } else {
      _note('PLUGIN state=${ps.runtimeType}');
    }
    _dumpOverlays('end');
    for (final s in _screenTexts()) {
      if (seen.add(s)) _note('TEXT end: $s');
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    final errNow = errFile.existsSync() ? errFile.lengthSync() : 0;
    if (errNow > errStart) {
      final raf = errFile.openSync();
      raf.setPositionSync(errStart);
      final added = utf8.decode(raf.readSync(errNow - errStart), allowMalformed: true);
      raf.closeSync();
      _note('ERRORS-ADDED ${errNow - errStart} bytes:\n$added');
    } else {
      _note('ERRORS-ADDED 0');
    }
    _note('DONE');
  });
}
