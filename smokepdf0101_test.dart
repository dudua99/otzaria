// Local-only smoke harness for smokepdf0101 (never committed to the app).
// Real app (Linux, Xvfb, library v45 + Talmud PDFs + an index of a small
// library). One action per merged PR that smoke0101 could not check.
// Run: flutter test integration_test/smokepdf0101_test.dart -d linux
//   --dart-define=OUT=<dir>

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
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

  testWidgets('smokepdf0101', timeout: Timeout.none, (tester) async {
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
    _note('lib=$libPath errors=${errFile.path} size0=$errStart only="$_only"');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    await _pumpFor(tester, const Duration(seconds: 8));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 400));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour skip buttons: ${skip.evaluate().length}');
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

    final library = await DataRepository.instance.library;
    _note('books=${library.getAllBooks().length} pdf=${library.getAllBooks().whereType<PdfBook>().length}');
    T? bookWhere<T extends Book>(bool Function(T) ok) {
      for (final b in library.getAllBooks()) {
        if (b is T && ok(b)) return b;
      }
      return null;
    }

    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));

    // ---------------- fixed page (chumash, v45) ----------------
    if (_want('daf')) {
      await guard('daf', () async {
        final book = bookWhere<TextBook>((b) => b.id == 1)!;
        await FixedPagePreferences.save(book, true);
        await TalmudDafAvailability.ensureLoaded();
        _note('daf: book=${book.title} supports=${TalmudDafAvailability.supports(book)}');
        final tab = TextBookTab(
          book: book,
          index: 0,
          commentators: const [],
          splitedView: false,
          showFixedPageView: true,
        );
        tabs.add(AddTab(tab));
        await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
        var st = tab.bloc.state as TextBookLoaded;
        if (!st.showFixedPageView) {
          tab.bloc.add(const ToggleFixedPageView(true));
          await _pumpFor(tester, const Duration(seconds: 3));
        }
        await _waitUntil(
          tester,
          () => find.byType(DafSelectablePage).evaluate().isNotEmpty,
          timeout: const Duration(minutes: 4),
        );
        await _pumpFor(tester, const Duration(seconds: 4));
        final commands = DafReaderCommands.forTab(tab)!;
        List<String> shown() => [
          for (final e in find.byType(DafSelectablePage).evaluate())
            (e.widget as DafSelectablePage).semanticsLabel ?? '?',
        ];
        String title() => tab.currentTitle.value;
        Future<void> settle() async {
          await _pumpFor(tester, const Duration(seconds: 3));
        }

        _note('daf: start layout=${commands.layout} hasDafPages=${commands.hasDafPages} shown=${shown()} title="${title()}"');

        // #8651: walk the first pages one by one (introductions, commentary
        // pages): the tab title follows every page.
        final titles = <String>[];
        final shownSeq = <String>[];
        for (var i = 0; i < 6; i++) {
          titles.add(title());
          shownSeq.add(shown().join('|'));
          commands.nextPage();
          await settle();
        }
        titles.add(title());
        shownSeq.add(shown().join('|'));
        _note('daf #8651 pages=$shownSeq titles=$titles');
        final distinctPages = shownSeq.toSet().length;
        final distinctTitles = titles.where((t) => t.isNotEmpty).toSet().length;
        _res(
          '#8651',
          titles.every((t) => t.isNotEmpty) && distinctPages > 1 && distinctTitles > 1,
          'fixed page Genesis: 7 pages one by one, title never empty, $distinctTitles titles for $distinctPages pages',
        );

        // #8640: book view, first page, turn once: the new spread is shown.
        commands.firstPage();
        await settle();
        commands.setLayout(DafBookLayout.cover);
        await settle();
        final first = shown();
        commands.nextPage();
        await _pumpFor(tester, const Duration(milliseconds: 150));
        final during = shown();
        await settle();
        final afterTurn = shown();
        _note('daf #8640 layout=${commands.layout} first=$first during=$during after=$afterTurn');
        _res(
          '#8640',
          commands.layout == DafBookLayout.cover &&
              afterTurn.isNotEmpty &&
              afterTurn.join() != first.join(),
          'book view: turning from the first page shows the next spread',
        );

        // #8661: daf arrows in an edition without daf pages turn the spread.
        final before = shown();
        commands.nextDaf();
        await settle();
        final afterDaf = shown();
        commands.previousDaf();
        await settle();
        final back = shown();
        _note('daf #8661 hasDafPages=${commands.hasDafPages} before=$before nextDaf=$afterDaf previousDaf=$back');
        _res(
          '#8661',
          !commands.hasDafPages &&
              afterDaf.join() != before.join() &&
              back.join() == before.join(),
          'chumash book view: next daf turns the spread, previous daf returns',
        );
        commands.setLayout(DafBookLayout.single);
        await settle();

        // #8648: Word export of real Genesis lines: footer runs are RTL.
        st = tab.bloc.state as TextBookLoaded;
        final bytes = WordExportService.createWordDocument(
          title: book.title,
          blocks: [
            for (final l in st.content.take(12))
              PrintBlock(kind: PrintBlockKind.text, text: l),
          ],
          format: PdfPageFormat.a4,
          isLandscape: false,
          pageMargin: 20,
        );
        final zip = ZipDecoder().decodeBytes(bytes);
        String xml(String name) =>
            utf8.decode(zip.files.firstWhere((f) => f.name == name).content as List<int>);
        final footer = xml('word/footer1.xml');
        final runs = RegExp(r'<w:r>(.*?)</w:r>', dotAll: true).allMatches(footer).toList();
        final rtlRuns = runs.where((m) => m.group(1)!.contains('<w:rtl/>')).length;
        final bidi = footer.contains('<w:bidi/>');
        final fields = RegExp(r'instrText[^>]*> (\w+) ').allMatches(footer).map((m) => m.group(1)).toList();
        _note('word #8648 files=${zip.files.map((f) => f.name).toList()} footerRuns=${runs.length} rtl=$rtlRuns bidi=$bidi fields=$fields');
        File('$_out/footer1.xml').writeAsStringSync(footer);
        _res(
          '#8648',
          runs.isNotEmpty && rtlRuns == runs.length && bidi && fields.join(',') == 'PAGE,NUMPAGES',
          'Word export of Genesis: every footer run rtl, paragraph bidi, PAGE before NUMPAGES',
        );
        tabs.add(RemoveTab(tab));
        await _pumpFor(tester, const Duration(seconds: 2));
      });
    }

    // ---------------- PDF (Talmud PDFs) ----------------
    if (_want('pdf')) {
      await guard('pdf', () async {
        final pdf = bookWhere<PdfBook>((b) => b.title == 'ברכות');
        _note('pdf: ברכות=${pdf?.path}');
        if (pdf == null) throw StateError('no ברכות pdf');
        // #8457 + #8701: open, zoom at once (no scroll before), zoom bar shows.
        final tab = PdfBookTab(book: pdf, pageNumber: 5);
        tabs.add(AddTab(tab));
        await _waitUntil(tester, () => tab.pdfViewerController.isReady, timeout: const Duration(minutes: 2));
        await _pumpFor(tester, const Duration(seconds: 2));
        final c = tab.pdfViewerController;
        _note('pdf #8457 ready pages=${c.pageCount} page=${c.pageNumber} zoom=${c.currentZoom} zoomBars=${find.byType(PdfZoomBar).evaluate().length}');
        _res('#8457', c.pageCount > 100 && find.byType(PdfZoomBar).evaluate().isEmpty,
            'ברכות PDF opens at page 5 (${c.pageCount} pages), first page shown, no error');
        final z0 = c.currentZoom;
        await c.setZoom(c.centerPosition, z0 * 1.5, duration: Duration.zero);
        await _pumpFor(tester, const Duration(seconds: 1));
        final bars = find.byType(PdfZoomBar).evaluate().length;
        _note('pdf #8701 zoom $z0 -> ${c.currentZoom} zoomBars=$bars');
        _res('#8701', bars == 1, 'first zoom right after opening (no scroll before) shows the zoom bar');
        tabs.add(RemoveTab(tab));
        await _pumpFor(tester, const Duration(seconds: 2));

        // the other half of #8701: a plain wheel scroll after opening does not.
        final tab2 = PdfBookTab(book: pdf, pageNumber: 5);
        tabs.add(AddTab(tab2));
        await _waitUntil(tester, () => tab2.pdfViewerController.isReady, timeout: const Duration(minutes: 2));
        await _pumpFor(tester, const Duration(seconds: 2));
        final z1 = tab2.pdfViewerController.currentZoom;
        final center = tester.getCenter(find.byType(Scaffold).last);
        final pointer = TestPointer(77, PointerDeviceKind.mouse);
        await tester.sendEventToBinding(pointer.hover(center));
        await tester.sendEventToBinding(pointer.scroll(const Offset(0, 120)));
        await _pumpFor(tester, const Duration(seconds: 1));
        await tester.sendEventToBinding(pointer.scroll(const Offset(0, 120)));
        await _pumpFor(tester, const Duration(seconds: 1));
        final bars2 = find.byType(PdfZoomBar).evaluate().length;
        _note('pdf #8701b wheel: zoom $z1 -> ${tab2.pdfViewerController.currentZoom} page=${tab2.pdfViewerController.pageNumber} zoomBars=$bars2');
        _res('#8701', bars2 == 0 && (tab2.pdfViewerController.currentZoom - z1).abs() < 0.001,
            'a plain wheel scroll right after opening shows no zoom bar');
        tabs.add(RemoveTab(tab2));
        await _pumpFor(tester, const Duration(seconds: 2));

        // #8439: commentators tab of the PDF.
        final src = PdfBookTab(book: pdf, pageNumber: 5)..activeCommentators = {'רש"י על ברכות', 'תוספות על ברכות'};
        final ctab = PdfCommentatorsTab(sourceTab: src, disposeSourceTabOnDispose: true);
        final texts0 = find.textContaining('רש"י').evaluate().length;
        tabs.add(AddTab(ctab));
        await _pumpFor(tester, const Duration(seconds: 15));
        final longTexts = [
          for (final e in find.byType(Text).evaluate())
            if (((e.widget as Text).data ?? (e.widget as Text).textSpan?.toPlainText() ?? '').length > 40)
              ((e.widget as Text).data ?? (e.widget as Text).textSpan!.toPlainText()).substring(0, 40),
        ];
        final rashi = find.textContaining('רש"י').evaluate().length;
        final rich = find.byType(RichText).evaluate().length;
        _note('pdf #8439 active=${src.activeCommentators}');
        _note('pdf #8439 tab="${ctab.title}" rashiTexts $texts0->$rashi richTexts=$rich long=${longTexts.take(6).toList()}');
        _res('#8439', rashi > texts0, 'PDF commentators tab of ברכות opens with רש"י / תוספות (smoke)');
        tabs.add(RemoveTab(ctab));
        await _pumpFor(tester, const Duration(seconds: 2));
      });
    }

    // ---------------- in-book search, final letter (#8591) ----------------
    if (_want('insearch')) {
      await guard('#8591', () async {
        final book = bookWhere<TextBook>((b) => b.title == 'אסתר')!;
        final probe = TextBookTab(book: book, index: 0, commentators: const []);
        tabs.add(AddTab(probe));
        await _waitUntil(tester, () => probe.bloc.state is TextBookLoaded);
        final content = (probe.bloc.state as TextBookLoaded).content;
        String plain(String h) => removeVolwels(h.replaceAll(RegExp(r'<[^>]*>'), ''));
        final line = content.indexWhere((l) => plain(l).contains('מלכה') && !plain(l).contains('מלך'));
        tabs.add(RemoveTab(probe));
        await _pumpFor(tester, const Duration(seconds: 2));
        _note('insearch: אסתר line=$line "${line < 0 ? '' : plain(content[line]).substring(0, 60)}"');
        final tab = TextBookTab(book: book, index: line, commentators: const [], searchText: 'מלך');
        tabs.add(AddTab(tab));
        await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
        await _pumpFor(tester, const Duration(seconds: 5));
        final lit = <String>[];
        for (final e in find.byWidgetPredicate((w) => w is RichText).evaluate()) {
          (e.widget as RichText).text.visitChildren((span) {
            if (span is TextSpan && span.text != null && (span.style?.backgroundColor != null || (span.style?.background?.color.a ?? 0) > 0)) {
              lit.add(removeVolwels(span.text!));
            }
            return true;
          });
        }
        final target = plain(content[line]);
        var rich = 0, spans = 0, bg = 0;
        final lineSpans = <String>[];
        for (final e in find.byWidgetPredicate((w) => w is RichText).evaluate()) {
          rich++;
          final t = (e.widget as RichText).text;
          final pt = removeVolwels(t.toPlainText());
          t.visitChildren((span) {
            spans++;
            final st = span.style;
            if (st?.background != null || st?.backgroundColor != null) bg++;
            if (pt.contains('ותבוא') && span is TextSpan && span.text != null) {
              lineSpans.add('${span.text!.length}:${st?.background?.color ?? st?.backgroundColor}:${st?.decoration}');
            }
            return true;
          });
        }
        final stt = tab.bloc.state as TextBookLoaded;
        _note('insearch diag rich=$rich spans=$spans bg=$bg state.searchText="${stt.searchText}" lineSpans=${lineSpans.take(20).toList()}');
        _note('insearch #8591 highlighted spans=${lit.length} ${lit.take(12).toList()}');
        _res('#8591', lit.any((t) => t.contains('מלכ') && !t.contains('מלך')),
            'in-book search "מלך" in אסתר highlights "המלכה" in the book (line $line: ${target.substring(0, 30)})');
        tabs.add(RemoveTab(tab));
        await _pumpFor(tester, const Duration(seconds: 2));
      });
    }

    // ---------------- index of a small library + search ----------------
    if (_want('search')) {
      await guard('search', () async {
        Category? cat(Category c, String title) {
          if (c.title == title) return c;
          for (final s in c.subCategories) {
            final r = cat(s, title);
            if (r != null) return r;
          }
          return null;
        }

        final torah = cat(library, 'תורה');
        final moed = cat(library, 'סדר מועד');
        _note('search: cats torah=${torah?.getAllBooks().length} moed=${moed?.getAllBooks().length}');
        final small = Library(categories: [?torah, ?moed]);
        final indexing = ctx.read<IndexingBloc>();
        _note('search: indexing at start ${indexing.state.runtimeType} ${indexing.state.booksProcessed}/${indexing.state.totalBooks}');
        // the app starts its own full-library run on an empty index: stop it,
        // then index only the small library.
        await _waitUntil(tester, () => indexing.state is IndexingInProgress,
            timeout: const Duration(seconds: 90), throwOnTimeout: false);
        _note('search: startup run ${indexing.state.runtimeType} ${indexing.state.booksProcessed}/${indexing.state.totalBooks}');
        indexing.add(CancelIndexing());
        await _pumpFor(tester, const Duration(seconds: 5));
        await _waitUntil(tester, () => indexing.state is! IndexingInProgress, timeout: const Duration(minutes: 3));
        _note('search: after cancel ${indexing.state.runtimeType}');
        final smallBooks = small.getAllBooks();
        final t0 = DateTime.now();
        var lastLog = DateTime.now();
        indexing.add(RunIndexing(library, books: smallBooks));
        await _pumpFor(tester, const Duration(seconds: 5));
        await _waitUntil(
          tester,
          () {
            if (DateTime.now().difference(lastLog).inSeconds > 30) {
              lastLog = DateTime.now();
              _note('  indexing ${indexing.state.runtimeType} ${indexing.state.booksProcessed}/${indexing.state.totalBooks}');
            }
            return indexing.state is! IndexingInProgress;
          },
          timeout: const Duration(minutes: 40),
        );
        _note('search: indexing ${indexing.state.runtimeType} after ${DateTime.now().difference(t0).inSeconds}s');

        final stab = SearchingTab('חיפוש', null);
        tabs.add(AddTab(stab));
        ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.search));
        await _pumpFor(tester, const Duration(seconds: 2));
        final sb = stab.searchBloc;
        Future<void> run(String q) async {
          sb.add(UpdateSearchQuery(q));
          await _pumpFor(tester, const Duration(seconds: 2));
          await _waitUntil(tester, () => !sb.state.isLoading, timeout: const Duration(minutes: 2));
          await _pumpFor(tester, const Duration(seconds: 2));
        }

        // #8481: results from Torah with taamim.
        await run('ויאמר אלהים');
        final taam = RegExp('[\u0591-\u05AF]');
        final withTaam = sb.state.results.where((r) => taam.hasMatch(r.text)).length;
        _note('search #8481 total=${sb.state.totalResults} shown=${sb.state.results.length} withTaamim=$withTaam first=${sb.state.results.take(3).map((r) => '${r.title}: ${r.reference}').toList()}');
        _res('#8481', sb.state.totalResults > 0 && withTaam > 0,
            'index search in Torah returns snippets with taamim, shown without error (font: look only)');

        // #8445: jump to a far category keeps the results window.
        await run('אמר רב');
        final facets = sb.state.facetCounts.entries.where((e) => e.value > 0).toList();
        _note('search #8445 total=${sb.state.totalResults} window=${sb.state.results.length} facets=${facets.take(30).map((e) => '${e.key}=${e.value}').toList()}');
        final far = facets.where((e) => e.key.split('/').length >= 4).toList();
        if (far.isEmpty) throw StateError('no deep facet');
        final target = far.last.key;
        sb.add(JumpToFacet(target, run: sb.searchRunId));
        await _pumpFor(tester, const Duration(seconds: 3));
        await _waitUntil(tester, () => !sb.state.isLoading, timeout: const Duration(minutes: 2));
        final jump = sb.state.jump;
        final at = jump == null ? null : jump.row - sb.state.resultsStart;
        final hit = (at != null && at >= 0 && at < sb.state.results.length) ? sb.state.results[at] : null;
        _note('search #8445 jump $target -> row=${jump?.row} start=${sb.state.resultsStart} window=${sb.state.results.length} hit=${hit?.title}:${hit?.reference} filePath=${hit?.filePath}');
        _res('#8445', jump != null && hit != null && sb.state.filterQuery == null,
            'jump to the last category "$target" lands on its first result, no filter set');
        tabs.add(RemoveTab(stab));
        await _pumpFor(tester, const Duration(seconds: 2));
      });
    }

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
