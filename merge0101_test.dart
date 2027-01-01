// Local-only (merge0101, based on smokepdf0101) smoke harness for smokepdf0101 (never committed to the app).
// Real app (Linux, Xvfb, library v45 + Talmud PDFs + an index of a small
// library). One action per merged PR that smoke0101 could not check.
// Run: flutter test integration_test/smokepdf0101_test.dart -d linux
//   --dart-define=OUT=<dir>

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'dart:math' as math;
import 'package:otzaria/find_ref/repository/find_ref_factory.dart';
import 'package:otzaria/find_ref/repository/db_reference_result.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/utils/note_anchor_utils.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/personal_notes/services/personal_notes_service.dart';
import 'package:otzaria/core/messages/notes_messages.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/pdf_book/view/pdf_outlines_screen.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:otzaria/plugins/bloc/plugin_system_bloc.dart';
import 'package:otzaria/plugins/bloc/plugin_system_event.dart';
import 'package:otzaria/plugins/services/plugin_usage_tracker.dart';
import 'package:otzaria/plugins/bloc/plugin_system_state.dart';
import 'package:otzaria/plugins/models/installed_plugin.dart';
import 'package:otzaria/settings/panels/tools_management_panel.dart';
import 'package:otzaria/plugins/services/plugin_packager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/core/error_log_file.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/bloc/indexing_bloc.dart';
import 'package:otzaria/indexing/bloc/indexing_event.dart';
import 'package:otzaria/indexing/bloc/indexing_state.dart';
import 'package:otzaria/library/models/library.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/pdf_book/view/pdf_zoom_bar.dart';
import 'package:otzaria/printing/print_content_models.dart';
import 'package:otzaria/printing/word_export_service.dart';
import 'package:otzaria/search/bloc/search_event.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_commentators_tab.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tzurat_hadaf/models/daf_reader_actions.dart';
import 'package:otzaria/tzurat_hadaf/models/daf_reader_geometry.dart';
import 'package:otzaria/tzurat_hadaf/repository/fixed_page_preferences.dart';
import 'package:otzaria/tzurat_hadaf/repository/talmud_daf_availability.dart';
import 'package:otzaria/utils/text/text_manipulation.dart';
import 'package:pdf/pdf.dart';
import 'package:tzurat_hadaf/tzurat_hadaf.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT');
const _only = String.fromEnvironment('ONLY');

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

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

bool _want(String group) => _only.isEmpty || _only.split(',').contains(group);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('merge0101', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    final libPath = await AppPaths.getLibraryPath();
    final errFile = File(ErrorLogFile.resolvePath());
    final errStart = errFile.existsSync() ? errFile.lengthSync() : 0;
    _note('lib=$libPath errors=${errFile.path} size0=$errStart only="$_only"');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final indexing = ctx.read<IndexingBloc>();
    final idxLog = <String>[];
    final idxSub = indexing.stream.listen((s) {
      final line =
          '${DateTime.now().toIso8601String().substring(11, 19)} ${s.runtimeType} ${s.booksProcessed}/${s.totalBooks}${s is IndexingError ? ' ${s.props}' : ''}';
      if (idxLog.isEmpty || idxLog.last.substring(9) != line.substring(9)) {
        idxLog.add(line);
      }
    });
    await _pumpFor(tester, const Duration(seconds: 8));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await windowManager.setSize(const Size(1600, 1000));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note(
      'rail ${[
        for (final l in ['ספרייה', 'חיפוש', 'הגדרות', 'Library', 'Settings']) '$l=${find.text(l).evaluate().length}',
      ]}',
    );
    final tabs = ctx.read<TabsBloc>();

    Future<void> guard(String pr, Future<void> Function() body) async {
      try {
        await body();
      } catch (e, st) {
        _res(pr, false, 'EXCEPTION $e ${st.toString().split('\n').take(4).join(' | ')}');
      }
    }

    Future<T> wait<T>(Future<T> f, {Duration timeout = const Duration(minutes: 2)}) async {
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

    final library = await DataRepository.instance.library;
    _note('books=${library.getAllBooks().length} pdf=${library.getAllBooks().whereType<PdfBook>().length}');
    T? bookWhere<T extends Book>(bool Function(T) ok) {
      for (final b in library.getAllBooks()) {
        if (b is T && ok(b)) return b;
      }
      return null;
    }

    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));

    // ---------------- #8710: library write during an index run ----------------
    if (_want('index')) {
      await guard('#8710', () async {
        _note('index: at start ${indexing.state.runtimeType} ${indexing.state.booksProcessed}/${indexing.state.totalBooks}');
        if (indexing.state is! IndexingInProgress) {
          indexing.add(StartIndexing(library));
        }
        await _waitUntil(
          tester,
          () => indexing.state is IndexingInProgress && (indexing.state.booksProcessed ?? 0) > 20,
          timeout: const Duration(minutes: 6),
        );
        final before = indexing.state.booksProcessed;
        _note('index #8710 building: ${indexing.state.booksProcessed}/${indexing.state.totalBooks}; closeForExternalWrite');
        final sql = SqliteDataProvider.instance;
        await wait(sql.closeForExternalWrite());
        await _pumpFor(tester, const Duration(seconds: 6));
        final held = '${indexing.state.runtimeType} ${indexing.state.booksProcessed}/${indexing.state.totalBooks}';
        _note('index #8710 while held: $held');
        await wait(sql.reopenAfterExternalWrite());
        await _pumpFor(tester, const Duration(seconds: 20));
        final after = '${indexing.state.runtimeType} ${indexing.state.booksProcessed}/${indexing.state.totalBooks}';
        _note('index #8710 20s after reopen: $after');
        final sawError = idxLog.any((l) => l.contains('IndexingError'));
        // the app may restart the run by itself; if not, start it as the
        // library-update flow does after the write.
        if (indexing.state is! IndexingInProgress) {
          _note('index #8710 no run after reopen, StartIndexing');
          indexing.add(StartIndexing(library));
          await _pumpFor(tester, const Duration(seconds: 10));
        }
        _res('#8710', !sawError,
            'index run held by a library write (at $before books): no IndexingError; held=$held; after reopen=$after');
      });
    }

    // ---------------- find (#8675, #8685, and together) ----------------
    if (_want('find')) {
      final finder = buildFindRefRepository();
      Future<List<DbReferenceResult>> refs(String q) async {
        final r = await wait(finder.findRefs(q));
        _note('  findRefs "$q" n=${r.length} top=${r.take(8).map((x) => '${x.title} :: ${x.reference} @${x.segment}').join(' || ')}');
        return r;
      }

      await guard('#8675', () async {
        final a = await refs('טור יוד');
        final b = await refs('טור יו"ד');
        final c = await refs('הטור');
        final d = await refs('טור יורה דעה');
        final e = await refs('טור יוד סימן א');
        _res('#8675',
            a.isNotEmpty && a.first.reference.contains('יורה דעה') && b.isNotEmpty && b.first.reference.contains('יורה דעה'),
            '"טור יוד" / "טור יו"ד" first result is the part יורה דעה (first: ${a.isEmpty ? '-' : a.first.reference}); "הטור" ${c.length}, "טור יורה דעה" ${d.length}, "טור יוד סימן א" first ${e.isEmpty ? '-' : e.first.reference}');
      });
      await guard('#8685', () async {
        final a = await refs('פרשת תשא');
        final b = await refs('פרשת כי תשא');
        final c = await refs('פרשת וילך');
        final d = await refs('פרשת פקודי');
        final e = await refs('פרשת לך');
        bool has(List<DbReferenceResult> r, String w) => r.take(10).any((x) => x.reference.contains(w));
        _res('#8685', has(a, 'כי תשא') && has(b, 'כי תשא') && has(c, 'וילך') && has(d, 'פקודי'),
            '"פרשת תשא" finds כי תשא, joined parashot (וילך, פקודי) found; "פרשת לך" top ${e.isEmpty ? '-' : e.first.reference}');
      });
      await guard('find-both', () async {
        // both PRs touch find: a book name + part, and a commentary + parasha
        final a = await refs('רש"י פרשת תשא');
        final b = await refs('טור אוח');
        final c = await refs('שולחן ערוך יוד');
        final d = await refs('בראשית פרשת תשא');
        _res('find-both', a.isNotEmpty && b.isNotEmpty && c.isNotEmpty,
            'combined: "רש"י פרשת תשא" ${a.isEmpty ? '-' : a.first.title + ' ' + a.first.reference}; "טור אוח" ${b.isEmpty ? '-' : b.first.reference}; "שולחן ערוך יוד" ${c.isEmpty ? '-' : c.first.reference}; "בראשית פרשת תשא" ${d.length}');
      });
    }

    // ---------------- notes (#8692, #8698, #8699) ----------------
    if (_want('notes')) {
      final repo = PersonalNotesRepository();
      String plain(String h) => removeVolwels(h.replaceAll(RegExp(r'<[^>]*>'), '')).replaceAll(RegExp(r'\s+'), ' ').trim();
      // a real line with an opening sign right before a tag: "(<b>word"
      await guard('#8698', () async {
        final re = RegExp(r'\(<(b|i|big|small|strong)>([\u05D0-\u05EA\u0591-\u05C7"]{2,})');
        String? hitBook;
        int? hitLine;
        String? word;
        TextBook? hitTb;
        final candidates = [
          'משנה ברורה', 'ביאור הלכה', 'קיצור שולחן ערוך', 'מסילת ישרים', 'חיי אדם', 'ערוך השולחן',
          'שולחן ערוך הרב', 'משנה תורה', 'כף החיים', 'בן איש חי',
        ];
        for (final t in candidates) {
          final b = bookWhere<TextBook>((b) => b.title.startsWith(t));
          if (b == null) continue;
          final text = await wait(b.text);
          final lines = text.split('\n');
          for (var i = 0; i < lines.length && i < 20000; i++) {
            final m = re.firstMatch(lines[i]);
            if (m != null) {
              hitBook = b.title;
              hitTb = b;
              hitLine = i;
              word = m.group(2);
              break;
            }
          }
          if (hitBook != null) break;
        }
        if (hitTb == null) throw StateError('no "(<tag>word" line found');
        final text = await wait(hitTb.text);
        final raw = text.split('\n')[hitLine!];
        final anchor = '($word';
        final range = locateAnchor(rawLine: raw, anchorText: anchor);
        final got = range == null ? null : projectLine(raw.substring(range.start, range.end)).normalized;
        _note('notes #8698 book=$hitBook line=$hitLine word=$word anchor="$anchor" got="$got" raw="${raw.length > 120 ? raw.substring(0, 120) : raw}"');
        // end to end: a note on "(word" in that line keeps the sign
        final key = personalNotesBookKey(hitTb);
        final note = await wait(repo.createNote(
          bookId: key,
          lineNumber: hitLine + 1,
          content: 'merge0101',
          contentPlain: 'merge0101',
          contentFormat: PersonalNoteContentFormat.plain,
          selectedText: anchor,
          requireWordAnchor: true,
        ));
        _note('notes #8698 note line=${note.lineNumber} end=${note.endLineNumber} anchorText="${note.anchorText}" prefix="${note.anchorPrefix}" start=${note.anchorStart} end=${note.anchorEnd}');
        _res('#8698', got != null && got.startsWith('(') && (note.anchorText ?? '').contains('('),
            'real line of $hitBook: "(" before <tag> stays in the anchor (locateAnchor "$got", note "${note.anchorText}")');
        await wait(repo.deleteNote(bookId: key, noteId: note.id));
      });

      await guard('#8692', () async {
        final b = bookWhere<TextBook>((b) => b.title == 'בראשית') ?? bookWhere<TextBook>((b) => b.id == 1)!;
        final lines = (await wait(b.text)).split('\n');
        // a line where a word appears exactly twice
        int? ln;
        String? w;
        for (var i = 0; i < lines.length && ln == null; i++) {
          final words = plain(lines[i]).split(' ').where((x) => x.length >= 3).toList();
          for (final x in words.toSet()) {
            if (words.where((y) => y == x).length == 2 && i + 1 < lines.length && plain(lines[i + 1]).contains(x)) {
              ln = i;
              w = x;
              break;
            }
          }
        }
        if (ln == null) throw StateError('no line');
        final key = personalNotesBookKey(b);
        Object? err;
        try {
          await wait(repo.createNote(
            bookId: key,
            lineNumber: ln + 1,
            content: 'merge0101',
            contentPlain: 'merge0101',
            contentFormat: PersonalNoteContentFormat.plain,
            selectedText: w,
            occurrenceIndex: 2,
            requireWordAnchor: true,
          ));
        } catch (e) {
          err = e;
        }
        final e1 = err is NoteWordsNotFoundError ? '(${err.lineNumber}, ${err.endLineNumber})' : '$err';
        final n = await wait(repo.createNote(
          bookId: key,
          lineNumber: ln + 1,
          content: 'merge0101',
          contentPlain: 'merge0101',
          contentFormat: PersonalNoteContentFormat.plain,
          selectedText: w,
          occurrenceIndex: 2,
        ));
        _note('notes #8692 בראשית line=${ln + 1} word="$w" (twice in the line, also in the next) required -> $e1; plain -> line=${n.lineNumber} end=${n.endLineNumber}');
        _res('#8692', err is NoteWordsNotFoundError && err.endLineNumber == null && n.endLineNumber == null,
            'third occurrence of a word that is twice in one line is not saved as a selection across lines');

        // #8699 on the same real note: a move inside the book works
        final moved = await wait(repo.moveNote(bookId: key, noteId: n.id, lineNumber: ln + 3));
        _note('notes #8699 move inside בראשית: ${n.lineNumber} -> ${moved.lineNumber}');
        // a note of a book that is not in the library cannot be moved, with a clean message
        final missingKey = personalNotesBookKeyFor('ספר שאינו בספרייה merge0101', b.source);
        final m = await wait(repo.createNote(
          bookId: missingKey,
          lineNumber: null,
          content: 'merge0101',
          contentPlain: 'merge0101',
          contentFormat: PersonalNoteContentFormat.plain,
        ));
        Object? moveErr;
        try {
          await wait(repo.moveNote(bookId: missingKey, noteId: m.id, lineNumber: 2));
        } catch (e) {
          moveErr = e;
        }
        final msg = moveErr == null ? null : NotesMessages.noteRepositionFailed(moveErr);
        final still = await wait(repo.loadStoredNote(m.id));
        _note('notes #8699 missing book: error=${moveErr.runtimeType} message="$msg" stored line=${still?.lineNumber}');
        _res('#8699', moved.lineNumber == ln + 3 && moveErr is StateError && !(msg ?? 'Bad state').contains('Bad state') && still != null && still.lineNumber == null,
            'move inside a real book works; move of a note whose book is missing is refused with "$msg", note unchanged');
        await wait(repo.deleteNote(bookId: key, noteId: n.id));
        await wait(repo.deleteNote(bookId: missingKey, noteId: m.id));
      });
    }

    // ---------------- PDF (#8696 outline, #8676 touchpad) ----------------
    if (_want('pdf')) {
      final pdf = bookWhere<PdfBook>((b) => b.title == 'ברכות');
      _note('pdf: ברכות=${pdf?.path}');
      Future<void> outlineCase(String name, Duration settleBeforeCollapse) async {
        if (pdf == null) throw StateError('no ברכות pdf');
        final tab = PdfBookTab(book: pdf, pageNumber: 5, openLeftPane: true);
        var outlineChanges = 0;
        tab.outline.addListener(() => outlineChanges++);
        tabs.add(AddTab(tab));
        await _waitUntil(tester, () => tab.pdfViewerController.isReady, timeout: const Duration(minutes: 2));
        await _pumpFor(tester, settleBeforeCollapse);
        final c = tab.pdfViewerController;
        List<String> rows() => [
          for (final e in find.descendant(of: find.byType(OutlineView), matching: find.byType(Text)).evaluate())
            (e.widget as Text).data ?? '',
        ].where((t) => t.isNotEmpty && t != 'חיפוש סימניה...').toList();
        int ident() => identityHashCode((tester.widget(find.byType(OutlineView)) as OutlineView).outline);
        String st() => 'page=${c.pageNumber} rows=${rows().length} expandAll=${find.byTooltip('הרחב הכל').evaluate().length} collapseAll=${find.byTooltip('כווץ הכל').evaluate().length} outlineId=${ident()} tabOutlineChanges=$outlineChanges';
        final outline = tab.outline.value;
        int depth(List<PdfOutlineNode>? n) => n == null || n.isEmpty ? 0 : 1 + n.map((c) => depth(c.children)).reduce(math.max);
        _note('pdf #8696[$name] tab outline top=${outline?.length} depth=${depth(outline)}; view outline top=${(tester.widget(find.byType(OutlineView)) as OutlineView).outline?.length} depth=${depth((tester.widget(find.byType(OutlineView)) as OutlineView).outline)}');
        _note('pdf #8696[$name] open: ${st()} ${rows().take(8).toList()}');
        await tester.tap(find.byTooltip('כווץ הכל').first);
        await tester.pump(const Duration(milliseconds: 100));
        final t100 = '${st()} ${rows().take(6).toList()}';
        await _pumpFor(tester, const Duration(seconds: 1));
        final t1 = '${st()} ${rows().take(6).toList()}';
        await _pumpFor(tester, const Duration(seconds: 3));
        final t4 = '${st()} ${rows().take(6).toList()}';
        _note('pdf #8696[$name] collapse +100ms: $t100');
        _note('pdf #8696[$name] collapse +1s: $t1');
        _note('pdf #8696[$name] collapse +4s: $t4');
        final collapsedRows = rows().length;
        final seq = <String>[];
        for (final p in [6, 7, 8]) {
          await wait(c.goToPage(pageNumber: p));
          await _pumpFor(tester, const Duration(seconds: 3));
          seq.add(st());
        }
        await wait(c.goToPage(pageNumber: 60));
        await _pumpFor(tester, const Duration(seconds: 3));
        final farRows = rows();
        seq.add(st());
        _note('pdf #8696[$name] paging: $seq');
        _note('pdf #8696[$name] far rows: ${farRows.take(10).toList()}');
        final kept = seq.take(3).every((x) => x.contains('rows=$collapsedRows ') && x.contains('expandAll=1'));
        _res('#8696', collapsedRows <= 4 && kept && farRows.length > collapsedRows,
            '[$name] ברכות PDF outline: after "כווץ הכל" $collapsedRows rows; kept while paging 5->6->7->8: $kept; far page 60 opens its chain (${farRows.length} rows)');
        tabs.add(RemoveTab(tab));
        await _pumpFor(tester, const Duration(seconds: 2));
      }

      await guard('#8696', () => outlineCase('settled 12s', const Duration(seconds: 12)));
      await guard('#8696', () => outlineCase('early 2s', const Duration(seconds: 2)));
      await guard('#8676', () async {
        if (pdf == null) throw StateError('no ברכות pdf');
        final tab = PdfBookTab(book: pdf, pageNumber: 10);
        tabs.add(AddTab(tab));
        await _waitUntil(tester, () => tab.pdfViewerController.isReady, timeout: const Duration(minutes: 2));
        await _pumpFor(tester, const Duration(seconds: 3));
        final c = tab.pdfViewerController;
        double y() => -c.value.getTranslation().y;
        final center = tester.getCenter(find.byType(PdfViewer).first);
        Future<Map<String, Object>> gesture(int updates, double step, int ms) async {
          final y0 = y();
          final pointer = TestPointer(90 + updates, PointerDeviceKind.trackpad);
          await tester.sendEventToBinding(pointer.panZoomStart(center));
          final during = <double>[];
          var pan = Offset.zero;
          for (var i = 0; i < updates; i++) {
            pan += Offset(0, -step);
            await tester.sendEventToBinding(pointer.panZoomUpdate(center, pan: pan));
            await tester.pump(Duration(milliseconds: ms));
            during.add(y() - y0);
          }
          await tester.sendEventToBinding(pointer.panZoomEnd());
          await _pumpFor(tester, const Duration(seconds: 3));
          return {'fingers': updates * step, 'during': during.map((d) => d.toStringAsFixed(1)).toList(), 'settled': (y() - y0)};
        }

        final short = await gesture(3, 10, 16);
        final slow = await gesture(30, 6, 16);
        _note('pdf #8676 zoom=${c.currentZoom} short=$short');
        _note('pdf #8676 drag=$slow');
        final s = (short['settled'] as double).abs();
        final f = short['fingers'] as double;
        final d = (slow['settled'] as double).abs();
        _res('#8676', s >= f - 1 && s <= 2 * f + 1 && (d - 180).abs() < 30,
            'trackpad on ברכות PDF: short 30px gesture settles at ${s.toStringAsFixed(1)}px (not thrown), slow 180px drag settles at ${d.toStringAsFixed(1)}px');
        tabs.add(RemoveTab(tab));
        await _pumpFor(tester, const Duration(seconds: 2));
      });
    }

    if (_want('pdftime')) {
      await guard('#8696-time', () async {
        final pdf = bookWhere<PdfBook>((b) => b.title == 'ברכות')!;
        final t0 = DateTime.now();
        String ms() => '${DateTime.now().difference(t0).inMilliseconds}ms';
        final tl = <String>[];
        final tab = PdfBookTab(book: pdf, pageNumber: 5, openLeftPane: true);
        tab.outline.addListener(() => tl.add('${ms()} outline=${identityHashCode(tab.outline.value)}'));
        tab.documentRef.addListener(() => tl.add('${ms()} documentRef=${identityHashCode(tab.documentRef.value)}'));
        tabs.add(AddTab(tab));
        await _waitUntil(tester, () => tab.pdfViewerController.isReady, timeout: const Duration(minutes: 2));
        tl.add('${ms()} ready');
        await _pumpFor(tester, const Duration(seconds: 30));
        _note('pdftime no interaction, 30s: $tl');
        // entries of the outline: first leaves with their pages
        final view = (tester.widget(find.byType(OutlineView)) as OutlineView).outline!;
        final leaves = <String>[];
        void walk(PdfOutlineNode n, String path) {
          if (n.children.isEmpty) {
            leaves.add('${n.title}@${n.dest?.pageNumber}');
          } else {
            for (final c in n.children) {
              walk(c, '$path/${n.title}');
            }
          }
        }
        view.forEach((n) => walk(n, ''));
        _note('pdftime leaves: ${leaves.take(12).toList()}');
        // collapse now (no more reloads expected) and page inside one entry
        List<String> rows() => [
          for (final e in find.descendant(of: find.byType(OutlineView), matching: find.byType(Text)).evaluate())
            (e.widget as Text).data ?? '',
        ].where((t) => t.isNotEmpty && t != 'חיפוש סימניה...').toList();
        final c = tab.pdfViewerController;
        await tester.tap(find.byTooltip('כווץ הכל').first);
        await _pumpFor(tester, const Duration(seconds: 2));
        final seq = <String>['collapsed page=${c.pageNumber} rows=${rows().length}'];
        for (final p in [6, 7, 8, 9, 10]) {
          await wait(c.goToPage(pageNumber: p));
          await _pumpFor(tester, const Duration(seconds: 2));
          seq.add('page=${c.pageNumber} rows=${rows().length}');
        }
        _note('pdftime paging after collapse: $seq; timeline now: $tl');
        tabs.add(RemoveTab(tab));
        await _pumpFor(tester, const Duration(seconds: 2));
      });
    }

    // ---------------- plugins (#8686) ----------------
    if (_want('plugins')) {
      await guard('#8686', () async {
        final pb = ctx.read<PluginSystemBloc>();
        List<InstalledPlugin> plist(PluginSystemState s) => s is PluginSystemLoaded ? s.plugins : const [];
        await _waitUntil(tester, () => plist(pb.state).isNotEmpty, timeout: const Duration(seconds: 60), throwOnTimeout: false);
        final work = Directory('$_out/plugins')..createSync(recursive: true);
        for (final id in ['merge0101.a', 'merge0101.b']) {
          if (plist(pb.state).any((p) => p.pluginId == id)) continue;
          final dir = Directory('${work.path}/$id')..createSync(recursive: true);
          File('${dir.path}/manifest.json').writeAsStringSync(jsonEncode({
            'schemaVersion': 1,
            'id': id,
            'name': 'בדיקה ${id.substring(id.length - 1)}',
            'version': '1.0.0',
            'entrypoint': 'index.html',
            'permissions': [],
          }));
          File('${dir.path}/index.html').writeAsStringSync('<html><body>merge0101</body></html>');
          final pack = await wait(PluginPackager.packDirectory(directoryPath: dir.path, outputPath: '${work.path}/$id.otzplugin', force: true));
          pb.add(InstallPluginRequested(pack.outputPath, isUserInitiated: true));
          await _waitUntil(tester, () => pb.state is PluginSystemInstallRequiresPermissions || plist(pb.state).any((p) => p.pluginId == id),
              timeout: const Duration(seconds: 60));
          final s0 = pb.state;
          if (s0 is PluginSystemInstallRequiresPermissions) {
            pb.add(ConfirmPluginInstall(s0.tempDirPath, s0.manifest, const {}));
          }
          await _waitUntil(tester, () => plist(pb.state).any((p) => p.pluginId == id), timeout: const Duration(seconds: 60));
          _note('plugins: installed $id (${pb.state.runtimeType})');
        }
        await _pumpFor(tester, const Duration(seconds: 2));
        final all = plist(pb.state);
        _note('plugins: ${all.map((p) => '${p.pluginId} enabled=${p.enabled} dev=${p.isDevelopment} measurable=${isPluginUseMeasurable(p)} required=${isPluginRequiredByApp(p.pluginId)}').toList()}');
        final cand = all.where((p) => p.enabled && !p.isDevelopment && isPluginUseMeasurable(p) && !isPluginRequiredByApp(p.pluginId)).toList();
        if (cand.length < 2) {
          _res('#8686', null, 'only ${cand.length} measurable bundled plugins: bulk uninstall check not possible');
          return;
        }
        // 40 idle days for every plugin = the "not in use" list of the panel
        final raw = Settings.getValue<String>(SettingsRepository.keyPluginUsage) ?? '';
        final json = raw.isEmpty ? <String, dynamic>{'v': 1, 'plugins': <String, dynamic>{}} : jsonDecode(raw) as Map<String, dynamic>;
        final recs = (json['plugins'] as Map).cast<String, dynamic>();
        for (final p in cand) {
          final r = Map<String, dynamic>.from((recs[p.pluginId] as Map?) ?? {});
          r['idle'] = 40;
          r['used'] = null;
          recs[p.pluginId] = r;
        }
        json['plugins'] = recs;
        await Settings.setValue<String>(SettingsRepository.keyPluginUsage, jsonEncode(json));
        final tracker = PluginUsageTracker();
        PluginUsageTracker.instance = tracker;
        tracker.sync(all, isOfflineMode: false);
        final a = cand[0], b = cand[1];
        _note('plugins #8686 unused a=${a.pluginId}:${tracker.isUnused(a)} b=${b.pluginId}:${tracker.isUnused(b)}');
        // the panel: "bulk uninstall" = selection of the unused ones; the user
        // also ticks a (chosen while unused). Then b is used before the delete.
        final sel = PluginSelection()
          ..enter(onlyIfUnused: true)
          ..selectAll([a.pluginId, b.pluginId], inUse: (id) => !tracker.isUnused(all.firstWhere((p) => p.pluginId == id)));
        // a was in use when chosen: untick and tick again while in use
        tracker.recordUse(a.pluginId);
        sel.toggle(a.pluginId, selected: false);
        sel.toggle(a.pluginId, selected: true, inUse: !tracker.isUnused(a));
        // b starts to be used after it was chosen as unused
        tracker.recordUse(b.pluginId);
        _note('plugins #8686 selection ids=${sel.ids} chosenInUse=${sel.chosenInUse} unused now a=${tracker.isUnused(a)} b=${tracker.isUnused(b)}');
        pb.add(UninstallPluginsRequested([a, b], onlyIfUnused: sel.onlyIfUnused, chosenInUse: sel.chosenInUse));
        await _pumpFor(tester, const Duration(seconds: 8));
        final left = plist(pb.state).map((p) => p.pluginId).toSet();
        _note('plugins #8686 after uninstall: a present=${left.contains(a.pluginId)} b present=${left.contains(b.pluginId)}');
        _res('#8686', !left.contains(a.pluginId) && left.contains(b.pluginId),
            'bulk uninstall: a plugin in use that the user ticked is removed; one used after it was ticked as unused is kept');
        pb.add(const SeedBundledPlugins());
        await _pumpFor(tester, const Duration(seconds: 5));
        _note('plugins #8686 reseed: a present=${plist(pb.state).any((p) => p.pluginId == a.pluginId)}');
      });
    }

    // ---------------- search after the index is built (#8684) ----------------
    if (_want('search')) {
      await guard('#8684', () async {
        var lastLog = DateTime.now();
        final t0 = DateTime.now();
        await _waitUntil(
          tester,
          () {
            if (DateTime.now().difference(lastLog).inSeconds > 60) {
              lastLog = DateTime.now();
              _note('  indexing ${indexing.state.runtimeType} ${indexing.state.booksProcessed}/${indexing.state.totalBooks}');
            }
            return indexing.state is! IndexingInProgress;
          },
          timeout: const Duration(minutes: 50),
        );
        _note('search: indexing ${indexing.state.runtimeType} after ${DateTime.now().difference(t0).inSeconds}s');
        final stab = SearchingTab('חיפוש', null);
        tabs.add(AddTab(stab));
        ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.search));
        await _pumpFor(tester, const Duration(seconds: 2));
        final sb = stab.searchBloc;
        sb.add(UpdateSearchQuery('אמר רב'));
        await _pumpFor(tester, const Duration(seconds: 2));
        await _waitUntil(tester, () => !sb.state.isLoading, timeout: const Duration(minutes: 2));
        await _pumpFor(tester, const Duration(seconds: 2));
        final facets = sb.state.facetCounts.entries.where((e) => e.value > 0 && e.key.split('/').length >= 4).toList();
        _note('search #8684 total=${sb.state.totalResults} deep facets=${facets.length} last=${facets.isEmpty ? '-' : facets.last.key}');
        if (facets.isEmpty) throw StateError('no deep facet');
        final target = facets.last.key;
        // a new search, and the click on the category while it still loads
        sb.add(UpdateSearchQuery('אמר רבי'));
        var loadingAtClick = false;
        for (var i = 0; i < 40 && !sb.state.isLoading; i++) {
          await tester.pump(const Duration(milliseconds: 5));
        }
        loadingAtClick = sb.state.isLoading;
        sb.add(JumpToFacet(target, run: sb.searchRunId));
        await _pumpFor(tester, const Duration(seconds: 2));
        await _waitUntil(tester, () => !sb.state.isLoading, timeout: const Duration(minutes: 2));
        await _pumpFor(tester, const Duration(seconds: 3));
        final jump = sb.state.jump;
        final at = jump == null ? null : jump.row - sb.state.resultsStart;
        final hit = (at != null && at >= 0 && at < sb.state.results.length) ? sb.state.results[at] : null;
        _note('search #8684 loadingAtClick=$loadingAtClick jump=${jump?.row} start=${sb.state.resultsStart} hit=${hit?.title}:${hit?.reference} path=${hit?.filePath}');
        _res('#8684', loadingAtClick && jump != null && hit != null,
            'click on category "$target" while "אמר רבי" still loads: the jump is kept and done at the end (hit ${hit?.title})');
        tabs.add(RemoveTab(stab));
        await _pumpFor(tester, const Duration(seconds: 2));
      });
    }

    await idxSub.cancel();
    _note('indexing states: $idxLog');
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
    for (final l in added.split('\n').where((l) => l.trim().isNotEmpty).take(60)) {
      _note('  ERRLINE ${l.length > 300 ? l.substring(0, 300) : l}');
    }
    _res('errors.txt', errEnd == errStart, 'no new line in errors.txt during the session');
    File('$_out/finished.txt').writeAsStringSync('ok');
  });
}
