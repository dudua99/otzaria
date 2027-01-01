// Local-only harness for firstup0101b (never committed to the app).
// MODE=create : 0.9.98.3 makes the data (personal books, attached library,
//               notes on a PDF, smart search vectors) through its own blocs.
// MODE=report : any version, only reads and reports.
// flutter test integration_test/fu2_test.dart -d linux
//   --dart-define=MODE=create|report --dart-define=OUT=<dir>

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/attached_libraries/bloc/attached_libraries_bloc.dart';
import 'package:otzaria/bookmarks/bloc/bookmark_bloc.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/core/windowing/app_window_keys.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_event.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/search_feedback/search_feedback_service.dart';
import 'package:otzaria/semantic_search/repository/semantic_search_repository.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';

import '../test/helpers/seforim_fixture_db.dart';
import 'fu2_ver.dart';

const _mode = String.fromEnvironment('MODE');
const _out = String.fromEnvironment('OUT');
const _tag = String.fromEnvironment('TAG', defaultValue: _mode);

void _note(String s) {
  // ignore: avoid_print
  print('[FU2] $s');
  File('$_out/log-$_tag.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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

Future<T> _await<T>(WidgetTester tester, Future<T> f, {int minutes = 3}) async {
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
  if (!await _waitUntil(tester, () => done, timeout: Duration(minutes: minutes))) {
    throw StateError('timeout');
  }
  if (error != null) throw error!;
  return value as T;
}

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

String _avail(dynamic a) {
  try {
    return 'phase=${a.phase} consent=${a.consentGranted} hidden=${a.hiddenReason} '
        'failure=${a.failure} staged=${a.stagedDataFound} usable=${a.isUsable}';
  } catch (e) {
    return '$a';
  }
}

final _home = Platform.environment['HOME']!;
final _personalDir = '$_home/ספרים אישיים';
final _importFile = '$_home/קבצים לייבוא/ספר מיובא.txt';
final _attachedPath = '$_home/ספרייה מצורפת/ספרייה מצורפת.db';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('fu2 $_tag', timeout: Timeout.none, (tester) async {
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
    _note('mode=$_mode home=$_home root=${await AppPaths.getDataRootPath()} lib=$libPath '
        'errors=${errFile.path} size0=$errStart');
    final ctx = tester.element(find.byType(App));
    ctx.read<BookmarkBloc>();
    ctx.read<HistoryBloc>();
    ctx.read<WorkspaceBloc>();
    final folders = ctx.read<CustomFoldersBloc>();
    final attached = ctx.read<AttachedLibrariesBloc>();
    final notesBloc = ctx.read<PersonalNotesBloc>();

    final seen = <String>{};
    for (var i = 0; i < 20; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
      _dumpOverlays('t=${i + 1}s');
      for (final s in _screenTexts()) {
        if (seen.add(s)) _note('TEXT t=${i + 1}s: $s');
      }
    }

    Future<List<Book>> allBooks() async {
      final library = await _await(tester, DataRepository.instance.library);
      return library.getAllBooks().toList();
    }

    Book? find1(List<Book> books, String title, {bool pdf = false}) {
      for (final b in books) {
        if (b.title == title && (pdf ? b is PdfBook : b is! PdfBook)) return b;
      }
      return null;
    }

    if (_mode == 'create') {
      await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
      await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
      await Settings.setValue<bool>('key-restore-all-windows', false);

      // 1. personal folder (Hebrew path) + one imported file
      folders.add(AddCustomFolder(_personalDir));
      await _pumpFor(tester, const Duration(seconds: 3));
      await _waitUntil(tester, () => !folders.state.isSyncing, timeout: const Duration(minutes: 5));
      _note('folders after add: ${folders.state.folders.map((f) => '${f.path} db=${f.addToDatabase}').toList()}');
      folders.add(ImportUserContentFiles([_importFile]));
      await _pumpFor(tester, const Duration(seconds: 5));
      await _waitUntil(tester, () => !folders.state.isSyncing, timeout: const Duration(minutes: 5));
      _note('import files: ${folders.state.importFiles.map((f) => f.toString()).toList()}');

      // 2. attached library (Hebrew file name)
      final dir = Directory('$_home/ספרייה מצורפת')..createSync(recursive: true);
      final created = SeforimFixtureDb.create(dir, SeforimFixtureVariant.full);
      File(created).renameSync(_attachedPath);
      attached.add(ImportAttachedLibraryFile(_attachedPath));
      await _waitUntil(tester, () => attached.state.libraries.isNotEmpty, timeout: const Duration(minutes: 2));
      await _pumpFor(tester, const Duration(seconds: 5));
      _note('attached: ${attached.state.libraries.map((l) => '${l.slug} "${l.displayName}" ${l.path} mode=${l.mode}').toList()} notice=${attached.state.notice?.text}');
      for (final b in await _await(tester, DataRepository.instance.library).then((l) => l.getAllBooks().toList())) {
        if (b.source.toString().contains('attached') || b.source.toString().contains('db')) {
          _note('attached book candidate: "${b.title}" source=${b.source}');
        }
      }

      // 3. smart search: staged qa491 model + vectors, installed by the app's own job
      final repo = SemanticSearchRepository.instance;
      var a = await _await(tester, repo.refresh());
      _note('semantic at start: ${_avail(a)}');
      if (!a.consentGranted) {
        await _await(tester, SearchFeedbackService.instance.grant());
        a = await _await(tester, repo.refresh());
        _note('semantic consent granted: ${_avail(a)}');
      }
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, true);
      final t0 = DateTime.now();
      try {
        await _await(tester, repo.enableAndDownload(), minutes: 30);
      } catch (e) {
        _note('enableAndDownload error $e');
      }
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, false);
      a = await _await(tester, repo.refresh());
      _note('semantic after install (${DateTime.now().difference(t0).inSeconds}s): ${_avail(a)}');
    }

    var books = await allBooks();
    final personal = find1(books, 'ספר אישי ראשון');
    final sub = find1(books, 'ספר בתת תיקייה');
    final imported = find1(books, 'ספר מיובא');
    final pdf = find1(books, 'קובץ פדף בדיקה', pdf: true);
    Book? attachedBook;
    for (final b in books) {
      if (personalNotesBookKey(b).contains('|db:')) {
        attachedBook ??= b;
      }
    }
    _note('LIB books=${books.length} personal=${personal?.source} sub=${sub?.source} imported=${imported?.source} '
        'pdf=${pdf?.runtimeType}:${pdf == null ? '' : (pdf as PdfBook).path} attached="${attachedBook?.title}" '
        'key=${attachedBook == null ? '' : personalNotesBookKey(attachedBook)}');

    if (_mode == 'create') {
      final tabs = ctx.read<TabsBloc>();
      for (final b in [personal, sub, imported, attachedBook].whereType<TextBook>()) {
        tabs.add(AddTab(TextBookTab(book: b, index: 1)));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      if (pdf is PdfBook) {
        tabs.add(AddTab(PdfBookTab(book: pdf, pageNumber: 2)));
        await _pumpFor(tester, const Duration(seconds: 5));
      }
      tabs.add(const SaveTabs());
      await _pumpFor(tester, const Duration(seconds: 2));

      final bm = ctx.read<BookmarkBloc>();
      for (final b in [personal, attachedBook].whereType<TextBook>()) {
        final ok = await _await(
          tester,
          bm.addBookmarkAndSave(ref: '${b.title} סימנייה', book: b, index: 2),
        );
        _note('bookmark ${b.title} saved=$ok');
      }
      for (final e in <(Book?, int, String)>[
        (personal, 3, 'הערה על ספר אישי'),
        (sub, 2, 'הערה על ספר בתת תיקייה'),
        (pdf, 2, 'הערה על עמוד 2 של PDF'),
        (attachedBook, 1, 'הערה על ספר מצורף'),
      ]) {
        final b = e.$1;
        if (b == null) continue;
        notesBloc.add(
          AddPersonalNote(
            bookId: personalNotesBookKey(b),
            lineNumber: e.$2,
            content: e.$3,
            contentPlain: e.$3,
            contentFormat: PersonalNoteContentFormat.plain,
          ),
        );
        await _pumpFor(tester, const Duration(seconds: 3));
      }
    }

    // ---------- report ----------
    for (final k in [TourSteps.statusKey, SettingsRepository.keyAutoUpdateIndex, 'key-restore-all-windows', SettingsRepository.keyOfflineMode]) {
      _note('SETTING $k = ${Settings.getValue<Object>(k)}');
    }
    _note('FOLDERS n=${folders.state.folders.length} syncing=${folders.state.isSyncing}');
    for (final f in folders.state.folders) {
      _note('FOLDER "${f.path}" db=${f.addToDatabase} merge=${f.mergeIntoLibrary} hidden=${f.hidden} exists=${Directory(f.path).existsSync()}');
    }
    for (final f in folders.state.importFiles) {
      _note('IMPORTFILE $f');
    }
    _note('ATTACHED (bloc as is) n=${attached.state.libraries.length}');
    attached.add(const LoadAttachedLibraries());
    await _waitUntil(tester, () => attached.state.libraries.isNotEmpty, timeout: const Duration(seconds: 30));
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('ATTACHED n=${attached.state.libraries.length} notice=${attached.state.notice?.text}');
    for (final l in attached.state.libraries) {
      _note('ATTACHED "${l.displayName}" slug=${l.slug} path=${l.path} exists=${File(l.path).existsSync()} mode=${l.mode} hidden=${l.hidden}');
    }
    final tabsState = ctx.read<TabsBloc>().state;
    _note('TABS n=${tabsState.tabs.length} current=${tabsState.currentTabIndex}');
    for (final t in tabsState.tabs) {
      final extra = t is TextBookTab
          ? ' index=${t.index} source=${t.book.source}'
          : t is PdfBookTab
          ? ' page=${t.pageNumber} path=${t.book.path} exists=${File(t.book.path).existsSync()}'
          : '';
      _note('TAB ${t.runtimeType} "${t.title}"$extra');
    }
    final bms = ctx.read<BookmarkBloc>().state;
    _note('BOOKMARKS n=${bms.bookmarks.length}');
    for (final b in bms.bookmarks) {
      _note('BOOKMARK "${b.ref}" book="${b.book.title}" source=${b.book.source} index=${b.index}');
    }
    final notesRepo = PersonalNotesRepository();
    final withNotes = await _await(tester, notesRepo.listBooksWithNotes());
    _note('NOTES books=${withNotes.length}');
    for (final info in withNotes) {
      final list = await _await(tester, notesRepo.loadStoredNotes(info.bookId));
      for (final n in list) {
        _note('NOTE ${info.bookId} line=${n.lineNumber} "${n.contentPlain}"');
      }
      // what the notes screen resolves (re-anchors against the book content)
      try {
        final loaded = await _await(tester, notesRepo.loadNotes(info.bookId));
        _note('NOTE-LOADED ${info.bookId} n=${loaded.length} ${loaded.map((n) => '${n.lineNumber}:${n.status}').toList()}');
      } catch (e) {
        _note('NOTE-LOADED ${info.bookId} EXCEPTION $e');
      }
    }
    // smart search
    try {
      final repo = SemanticSearchRepository.instance;
      final a = await _await(tester, repo.refresh());
      _note('SEMANTIC ${_avail(a)}');
      try {
        final d = repo as dynamic;
        _note('SEMANTIC model choice=${d.modelChoice} active=${d.activeModelChoice} catalogLabel=${d.preferredCatalogLabel} '
            'catalogInstalled=${d.hasCatalogModelInstalled} switchPending=${d.isCatalogSwitchPending} '
            'installedDataUsable=${(a as dynamic).installedDataUsable}');
      } catch (e) {
        _note('SEMANTIC (no catalog fields on this version)');
      }
      try {
        final vi = await _await(tester, repo.vectorsInfo());
        _note('SEMANTIC vectors $vi');
      } catch (e) {
        _note('SEMANTIC vectors EXCEPTION $e');
      }
      if (a.isUsable) {
        _note('SEMANTIC search: ${await _await(tester, smartSearch('קריאת שמע על המיטה'), minutes: 5)}');
      }
    } catch (e) {
      _note('SEMANTIC EXCEPTION $e');
    }
    if (_mode == 'sem') {
      // what the settings screen says about the smart search data
      try {
        for (final e in find.byType(Dialog).evaluate().toList()) {
          Navigator.of(e, rootNavigator: true).maybePop();
        }
        await _pumpFor(tester, const Duration(seconds: 1));
        final keys = AppWindowKeys.of(tester.element(find.byType(Scaffold).first));
        final ok = await _await(
          tester,
          keys.mainWindowScreen.currentState!.handleInternalDeepLink('otzaria://open/settings/system'),
        );
        await _pumpFor(tester, const Duration(seconds: 4));
        _note('SEM settings opened=$ok');
        final seenSem = <String>{};
        for (var i = 0; i < 40; i++) {
          for (final t in _screenTexts()) {
            if (seenSem.add(t) && (t.contains('חכם') || t.contains('הורד') || t.contains('נתוני') || t.contains('GB') || t.contains('וקטור'))) {
              _note('SEM TEXT: $t');
            }
          }
          final sc = find.byType(Scrollable);
          if (sc.evaluate().isEmpty) break;
          await tester.drag(sc.last, const Offset(0, -400), warnIfMissed: false);
          await _pumpFor(tester, const Duration(milliseconds: 400));
        }
      } catch (e) {
        _note('SEM EXCEPTION $e');
      }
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
