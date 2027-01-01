// Local-only smoke harness for smoke0101b (never committed to the app).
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
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/personal_notes/models/pdf_note_anchor.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';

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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('smoke0101b', timeout: Timeout.none, (tester) async {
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

    const paneTypes = [
      'ReaderCommentaryPane',
      'TabbedCommentaryPanel',
      'PageShapeScreen',
      'SplitedViewScreen',
      'FixedPageLoading',
    ];

    // ---------- #8606: commentary pane in every view ----------
    final genesis = bookByTitle('בראשית');
    for (final mode in ['beside', 'below', 'pageShape', 'fixed']) {
      await guard('#8606 $mode', () async {
        if (genesis == null) throw StateError('no בראשית');
        await closeAll();
        final tab = TextBookTab(
          book: genesis,
          index: 20,
          commentators: const ['רש"י'],
          openCommentaryPane: true,
          splitedView: mode == 'beside',
          showPageShapeView: mode == 'pageShape',
          showFixedPageView: mode == 'fixed',
        );
        tabs.add(AddTab(tab));
        await _pumpFor(tester, const Duration(seconds: 12));
        final t = _types(paneTypes);
        final like = _typesLike(['Daf', 'FixedPage', 'PageShape', 'Commentary']);
        final rashi = find.textContaining('רש"י').evaluate().length;
        final texts = find.textContaining('בראשית').evaluate().length;
        _note('  $mode: types=$t like=$like rashiTexts=$rashi genesisTexts=$texts tabs=${tabs.state.tabs.length}');
        final ok = switch (mode) {
          'beside' || 'below' => t['ReaderCommentaryPane']! > 0 && t['SplitedViewScreen']! > 0,
          'pageShape' => t['PageShapeScreen']! > 0,
          _ => like.keys.any((k) => k.contains('Daf') || k.contains('FixedPage')) && t['FixedPageLoading'] == 0,
        };
        _res('#8606 $mode', ok && rashi > 0, 'Genesis with רש"י opens, pane built, רש"י shown');
        // close and reopen the pane through the controller on the tab
        if (mode != 'pageShape') {
          for (final open in [false, true]) {
            final c = tab.commentaryPane;
            if (c == null) throw StateError('no commentaryPane');
            open ? c.open() : c.close();
            await _pumpFor(tester, const Duration(seconds: 2));
            _note('  $mode setOpen($open): ${_types(paneTypes)} rashiTexts=${find.textContaining('רש"י').evaluate().length}');
          }
        }
      });
    }

    // ---------- #8678 places: several books open, font change, tab switching ----------
    await guard('#8678 tabs+font', () async {
      await closeAll();
      final titles = ['בראשית', 'שמות', 'ויקרא', 'במדבר', 'דברים', 'יהושע', 'שופטים', 'ישעיהו'];
      for (final t in titles) {
        final b = bookByTitle(t);
        if (b != null) tabs.add(AddTab(TextBookTab(book: b, index: 0)));
      }
      await _pumpFor(tester, const Duration(seconds: 8));
      final n = tabs.state.tabs.length;
      for (var i = 0; i < n; i++) {
        tabs.add(SetCurrentTab(i));
        await _pumpFor(tester, const Duration(milliseconds: 700));
      }
      _note('  tabs open=$n current=${tabs.state.currentTabIndex}');
      final sb = ctx.read<SettingsBloc>();
      final f0 = sb.state.fontFamily;
      for (final f in ['Noto Sans Hebrew', f0]) {
        sb.add(UpdateFontFamily(f));
        await _pumpFor(tester, const Duration(seconds: 3));
        _note('  font -> "${sb.state.fontFamily}" shownTexts(בראשית)=${find.textContaining('בראשית').evaluate().length}');
      }
      _res('#8678 tabs+font', n >= 6 && sb.state.fontFamily == f0, '$n books, switch through all, font change and back');
    });

    // ---------- #8611: tools and extensions screen ----------
    await guard('#8611', () async {
      await closeAll();
      Finder? rail;
      for (final l in ['הרחבות', 'כלים']) {
        final f = find.text(l);
        if (f.evaluate().isNotEmpty) {
          rail = f.first;
          break;
        }
      }
      if (rail == null) throw StateError('no rail item');
      await tester.tap(rail);
      await _pumpFor(tester, const Duration(seconds: 4));
      final like = _typesLike(['ToolsLauncher', 'ContextOverlay', 'ToolTile']);
      final groups = {
        for (final l in ['כלים', 'תוספים', 'תוספים מאושרים', 'תוספים שלא אושרו', 'לוח שנה', 'גימטריה']) l: find.text(l).evaluate().length,
      };
      _note('  tools panel: $like groups=$groups');
      _res('#8611', like.keys.any((k) => k.contains('ToolsLauncher')) && groups['לוח שנה']! + groups['גימטריה']! > 0, 'tools panel opens with its sections');
      for (final tool in ['לוח שנה', 'גימטריה']) {
        final f = find.text(tool);
        if (f.evaluate().isEmpty) {
          _res('#8678 $tool', null, 'not in the panel');
          continue;
        }
        final e0 = _flutterErrors;
        await tester.tap(f.first);
        await _pumpFor(tester, const Duration(seconds: 5));
        _note('  opened $tool: tabs=${tabs.state.tabs.length} ${_typesLike(['Calendar', 'Gematria'])}');
        _res('#8678 $tool', _flutterErrors == e0, 'opens from the tools panel');
        for (var i = 0; i < 2; i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await _pumpFor(tester, const Duration(milliseconds: 500));
        }
        final again = find.text('הרחבות').evaluate().isNotEmpty ? find.text('הרחבות') : find.text('כלים');
        if (find.text(tool).evaluate().isEmpty && again.evaluate().isNotEmpty) {
          await tester.tap(again.first);
          await _pumpFor(tester, const Duration(seconds: 3));
        }
      }
      for (var i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 500));
      }
    });

    // ---------- a PDF with a personal note ----------
    await guard('pdf+note', () async {
      await closeAll();
      final dir = Directory('$_out/pdf')..createSync(recursive: true);
      final path = '${dir.path}/smoke-notes.pdf';
      final doc = pw.Document();
      for (var i = 1; i <= 6; i++) {
        doc.addPage(pw.Page(pageFormat: PdfPageFormat.a4, build: (_) => pw.Center(child: pw.Text('Page $i', style: const pw.TextStyle(fontSize: 40)))));
      }
      File(path).writeAsBytesSync(await _await(tester, doc.save()));
      final book = PdfBook(title: 'בדיקת עשן PDF', path: path);
      final repo = PersonalNotesRepository();
      final key = personalNotesBookKey(book);
      final notes = await _await(
        tester,
        repo.addNote(
          bookId: key,
          lineNumber: 2,
          content: 'הערת עשן',
          contentPlain: 'הערת עשן',
          contentFormat: PersonalNoteContentFormat.plain,
          pdfAnchor: PdfNoteAnchor(pageNumber: 2, x: 0.5, y: 0.5, documentId: pdfPersonalNoteDocumentId(book)),
        ),
      );
      _note('  pdf note added: key=$key notes=${notes.length}');
      final tab = PdfBookTab(book: book, pageNumber: 2, openLeftPane: true);
      tabs.add(AddTab(tab));
      await _pumpFor(tester, const Duration(seconds: 10));
      final like = _typesLike(['PdfViewer', 'PdfBook', 'NoteMarker', 'PersonalNote']);
      _note('  pdf open: $like page=${tab.pdfViewerController.isReady ? tab.pdfViewerController.pageNumber : null}');
      tab.jumpToPage(5);
      await _pumpFor(tester, const Duration(seconds: 3));
      final p5 = tab.pdfViewerController.isReady ? tab.pdfViewerController.pageNumber : null;
      tab.jumpToPage(2);
      await _pumpFor(tester, const Duration(seconds: 3));
      final p2 = tab.pdfViewerController.isReady ? tab.pdfViewerController.pageNumber : null;
      _note('  pdf jump 5 -> $p5, back 2 -> $p2; ${_typesLike(['NoteMarker', 'PersonalNote'])}');
      _res('pdf+note', like.keys.any((k) => k.contains('PdfViewer')) && p5 == 5 && p2 == 2, 'PDF with a note opens and jumps');
      for (final n in notes) {
        await _await(tester, repo.deleteNote(bookId: key, noteId: n.id));
      }
      _note('  pdf notes after delete: ${(await _await(tester, repo.loadNotes(key))).length}');
    });

    await closeAll();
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
    _res('errors.txt', errEnd == errStart, 'no new line in errors.txt during the session');
    File('$_out/finished.txt').writeAsStringSync('ok');
  });
}
