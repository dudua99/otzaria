// Local-only smoke harness for smoke0101 (never committed to the app).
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
import 'package:otzaria/data/repository/book_toc_loader.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/find_ref/repository/find_ref_factory.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/library/bloc/library_bloc.dart';
import 'package:otzaria/library/bloc/library_event.dart';
import 'package:otzaria/library/view/library_result_filters.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/view/toc_filter.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:window_manager/window_manager.dart';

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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('smoke0101', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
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
    // #8540: the old engine's book-order files are removed when our index
    // run starts; let it start, then stop it.
    final idxRoot = await AppPaths.getIndexPath();
    const oldFiles = ['otzaria_book_order.json', 'otzaria_book_numbers.json', 'otzaria_book_order.lock'];
    List<String> leftOld() => [
      for (final n in oldFiles)
        if (File('$idxRoot/$n').existsSync()) n,
    ];
    _note('  #8540 before: ${leftOld()} indexing=${ctx.read<IndexingBloc>().state.runtimeType}');
    ctx.read<IndexingBloc>().add(
      StartIndexing(await DataRepository.instance.library),
    );
    await _pumpFor(tester, const Duration(seconds: 25));
    final left8540 = leftOld();
    _note('  #8540 after 33s: $left8540 indexing=${ctx.read<IndexingBloc>().state.runtimeType}');
    ctx.read<IndexingBloc>().add(CancelIndexing());
    await _pumpFor(tester, const Duration(seconds: 3));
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
        for (final l in ['ספרייה', 'חיפוש', 'הגדרות', 'Library', 'Settings']) '$l=${find.text(l).evaluate().length}',
      ]}',
    );

    Future<void> guard(String pr, Future<void> Function() body) async {
      try {
        await body();
      } catch (e, st) {
        _res(pr, false, 'EXCEPTION $e ${st.toString().split('\n').take(3).join(' | ')}');
      }
    }

    // ---------- find-ref, the same factory the window uses ----------
    final finder = buildFindRefRepository();
    Future<List<String>> refs(String q) async {
      final r = await _await(tester, finder.findRefs(q));
      final out = [for (final x in r) '${x.title} :: ${x.reference}'];
      _note('  findRefs "$q" n=${out.length} top=${out.take(12).join(' || ')}');
      return out;
    }

    await guard('#8625', () async {
      final a = await refs('פרשת בשלח');
      final b = await refs('רש"י פרשת בשלח');
      _res(
        '#8625',
        a.any((r) => r.contains('בשלח')) && b.any((r) => r.contains('בשלח')),
        '"פרשת בשלח" / "רש"י פרשת בשלח" bring parasha בשלח',
      );
    });
    await guard('#8511', () async {
      final a = await refs('תשובות הרשבא תשובה קלג');
      _res(
        '#8511',
        a.any((r) => RegExp(r'חלק א( |$)').hasMatch(r) || r.contains('ח"א')),
        'רשב"א חלק א (סימן) is offered for "תשובה קלג"',
      );
    });
    await guard('#8459', () async {
      final g = await refs('שבת כג ב בגמרא');
      final m = await refs('שבת כג ב במשנה');
      final gOk =
          g.isNotEmpty &&
          g.first.contains('דף כג') &&
          !g.any((r) => r.split(' :: ').last.contains('משנה'));
      final mOk =
          m.isNotEmpty &&
          m.first.contains('משנה') &&
          !m.any((r) => r.split(' :: ').last.contains('דף'));
      _res('#8459', gOk && mOk, 'גמרא-only / משנה-only by the deciding word');
    });
    await guard('#8437', () async {
      final a = await refs('שיעורי רבי דוד פוברסקי ב"ק');
      _res(
        '#8437',
        a.isNotEmpty && a.take(3).every((r) => r.contains('בבא קמא') || r.contains('ב"ק')),
        'tractate initials after a long name',
      );
    });
    await guard('#8432', () async {
      final a = await refs('חידושי הר"ן על פסחים');
      _res('#8432', a.isNotEmpty, '"על" before the host title keeps the match');
    });
    await guard('#8431', () async {
      final a = await refs('בית מאיר יורה דעה קי');
      _res(
        '#8431',
        a.isNotEmpty && !a.any((r) => RegExp('יורה דעה.*בית מאיר').hasMatch(r.split(' :: ').last)),
        'book name not doubled in the reference',
      );
    });
    await guard('#8385', () async {
      final a = await refs('צל"ח מעילה דף קמח');
      final b = await refs('פסקי הרא"ש על בבא מציעא דף כה');
      final c = await refs('מסכת שקלים דף יח');
      _res(
        '#8385',
        !a.any((r) => r.contains('ציון לנפש חיה על מגילה')) &&
            b.any((r) => r.contains('רא"ש') && r.contains('בבא מציעא')) &&
            !c.any((r) => r.startsWith('מאירי')),
        'missing daf: no far fuzzy book, the found book stays',
      );
    });

    // ---------- library search (#8299) ----------
    await guard('#8299', () async {
      final lib = ctx.read<LibraryBloc>();
      lib.add(const UpdateSearchQuery('פלא'));
      lib.add(const SearchBooks());
      await _pumpFor(tester, const Duration(seconds: 6));
      final r = displayedLibraryResults(lib.state);
      _note(
        '  library "פלא": shelves=${r.shelves.map((c) => c.title).take(5).toList()} '
        'books=${r.books.map((b) => b.title).take(5).toList()} '
        'folders=${r.folders.length}',
      );
      _res(
        '#8299',
        !r.shelves.any((c) => c.title.contains('הפלאה')) &&
            r.books.take(5).any((b) => b.title.startsWith('פלא')),
        'shelf "ספר הפלאה" not before the books, פלא יועץ in top 5',
      );
      lib.add(const UpdateSearchQuery(''));
    });

    final library = await _await(tester, DataRepository.instance.library);
    TextBook? bookByTitle(String t) {
      for (final b in library.getAllBooks()) {
        if (b is TextBook && b.title == t) return b;
      }
      return null;
    }

    // ---------- TOC filter (#8627) ----------
    await guard('#8627', () async {
      var any = false;
      for (final (t, q, want) in const [
        ('תלמוד ירושלמי ברכות', 'א, ב', 'פרק א, הלכה ב'),
        ('ביאור הגר"א על שולחן ערוך אורח חיים', 'כא, ב', 'סימן כא, סעיף ב'),
        ('ביאור הגר"א על שולחן ערוך אורח חיים', 'סימן כא, סעיף', 'סימן כא, סעיף'),
      ]) {
        final b = bookByTitle(t);
        if (b == null) {
          _note('  toc: no book $t');
          continue;
        }
        any = true;
        final toc = await _await(tester, loadBookToc(b));
        final flat = flattenToc(filterTocEntriesForSearch(toc, q));
        final leaves = [for (final e in flat) if (e.children.isEmpty) e.fullText];
        _note('  toc "$t" "$q" -> n=${leaves.length} ${leaves.take(6).toList()}');
        _res(
          '#8627',
          leaves.isNotEmpty && leaves.first.startsWith(want),
          'book "$t": "$q" first leaf starts with "$want"',
        );
      }
      if (any) return;
      _res('#8627', null, 'no test book found');
    });

    // ---------- workspace name only with several (#8587) ----------
    await guard('#8587', () async {
      final ws = ctx.read<WorkspaceBloc>();
      final n0 = ws.state.workspaces.length;
      final name0 = ws.state.activeWorkspace?.name ?? '';
      final shown0 = name0.isEmpty ? 0 : find.text(name0).evaluate().length;
      _note('  workspaces=$n0 active="$name0" textShown=$shown0');
      if (n0 == 1) {
        ws.add(const AddWorkspace(name: 'בדיקת עשן', tabs: [], currentTabIndex: 0));
        await _pumpFor(tester, const Duration(seconds: 2));
        final n1 = ws.state.workspaces.length;
        final shown1 = find.text(ws.state.activeWorkspace?.name ?? '').evaluate().length;
        _note('  after add: workspaces=$n1 active="${ws.state.activeWorkspace?.name}" textShown=$shown1');
        _res('#8587', shown0 == 0 && n1 == 2 && shown1 > 0, 'name hidden with one workspace, shown with two');
        final added = ws.state.workspaces.firstWhere((w) => w.name == 'בדיקת עשן');
        final other = ws.state.workspaces.firstWhere((w) => w.id != added.id);
        ws.add(RemoveWorkspace(added.id, targetWorkspaceId: other.id));
        await _pumpFor(tester, const Duration(seconds: 2));
        _note('  cleanup: workspaces=${ws.state.workspaces.length}');
      } else {
        _res('#8587', null, 'started with $n0 workspaces');
      }
    });

    // ---------- open a real book (#8504 #8602 #8480 #8538 #8599 #8461) ----------
    await guard('open-book', () async {
      final b = bookByTitle('בראשית');
      if (b == null) throw StateError('no בראשית');
      ctx.read<TabsBloc>().add(AddTab(TextBookTab(book: b, index: 0)));
      await _pumpFor(tester, const Duration(seconds: 8));
      final tabs = ctx.read<TabsBloc>().state.tabs.length;
      final texts = find.textContaining('בראשית').evaluate().length;
      _note('  open בראשית: tabs=$tabs textsWithבראשית=$texts');
      _res('open-book', tabs >= 1 && texts > 0, 'בראשית opens and shows text');
      // a dialog over the book and back (#8480): the book stays, no error
      final nav = Navigator.of(tester.element(find.byType(Scaffold).first), rootNavigator: true);
      unawaited(
        showDialog<void>(
          context: nav.context,
          builder: (_) => const AlertDialog(content: Text('smoke')),
        ),
      );
      await _pumpFor(tester, const Duration(seconds: 2));
      final dlg = find.text('smoke').evaluate().length;
      nav.pop();
      await _pumpFor(tester, const Duration(seconds: 2));
      _res(
        '#8480',
        dlg == 1 && find.textContaining('בראשית').evaluate().isNotEmpty,
        'dialog over an open book and closed, book still shown',
      );
    });

    // ---------- #8540 old engine book-order files ----------
    _res('#8540', left8540.isEmpty, 'old engine book-order files removed from $idxRoot (left: $left8540)');

    await _pumpFor(tester, const Duration(seconds: 3));
    final errEnd = errFile.existsSync() ? errFile.lengthSync() : 0;
    var added = '';
    if (errEnd > errStart) {
      final raf = errFile.openSync();
      raf.setPositionSync(errStart);
      added = const Utf8Decoder(allowMalformed: true).convert(raf.readSync(errEnd - errStart));
      raf.closeSync();
    }
    _note('errors.txt size $errStart -> $errEnd');
    for (final l in added.split('\n').where((l) => l.trim().isNotEmpty).take(40)) {
      _note('  ERRLINE ${l.length > 300 ? l.substring(0, 300) : l}');
    }
    _res('errors.txt', errEnd == errStart, 'no new line in errors.txt during the session');
    File('$_out/finished.txt').writeAsStringSync('ok');
  });
}
