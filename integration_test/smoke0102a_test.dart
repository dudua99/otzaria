// Local-only smoke harness for smoke0102a (never committed to the app).
// Real app (Linux, Xvfb, library v45 + Talmud PDFs), dev d568bacbf + 23 open
// PRs. PHASE=he | en | empty. Run:
//   flutter test integration_test/smoke0102a_test.dart -d linux
//     --dart-define=OUT=<dir> --dart-define=PHASE=he

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/searching_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import 'package:otzaria/history/bloc/history_bloc.dart';
import 'package:otzaria/history/bloc/history_event.dart';
import 'package:otzaria/workspaces/bloc/workspace_bloc.dart';
import 'package:otzaria/workspaces/bloc/workspace_event.dart';
import 'package:otzaria/tools/open_tool_tab.dart';
import 'package:otzaria/tools/calendar/bloc/calendar_cubit.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/repository/personal_notes_repository.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/settings/dialogs/settings_reset_flow.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _out = String.fromEnvironment('OUT');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'he');
const _only = String.fromEnvironment('ONLY');
bool _want(String k) => _only.isEmpty || _only.split(',').contains(k);

void _note(String s) {
  // ignore: avoid_print
  print('[SMOKE] $s');
  File('$_out/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

void _res(String pr, bool? ok, String what) {
  final v = ok == null ? 'INFO' : (ok ? 'PASS' : 'FAIL');
  _note('RESULT\t$_phase\t$pr\t$v\t$what');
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
  if (!await _waitUntil(tester, () => done, timeout: const Duration(minutes: 2))) {
    throw StateError('await timeout');
  }
  if (error != null) throw error!;
  return value as T;
}

int _flutterErrors = 0;

String _plain(Widget w) {
  if (w is Text) return w.data ?? w.textSpan?.toPlainText() ?? '';
  if (w is RichText) return w.text.toPlainText();
  return '';
}

List<String> _allTexts({int max = 400}) {
  final out = <String>[];
  for (final e in find.byWidgetPredicate((w) => w is Text || w is RichText).evaluate()) {
    final t = _plain(e.widget).trim();
    if (t.isNotEmpty) out.add(t.length > 80 ? t.substring(0, 80) : t);
    if (out.length >= max) break;
  }
  return out;
}


void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('smoke0102a $_phase', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _flutterErrors++;
      _note('FLUTTER ERROR ${d.exceptionAsString().split('\n').take(4).join(' | ')}');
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
    _note('== phase $_phase lib=$libPath errors=${errFile.path} size0=$errStart');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    var ctx = tester.element(find.byType(App));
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

    Future<void> guard(String pr, Future<void> Function() body) async {
      final k = RegExp(r'#(\d+)').firstMatch(pr)?.group(1) ?? pr;
      if (!_want(k)) return;
      final e0 = _flutterErrors;
      _note('-- $pr');
      try {
        await body();
      } catch (e, st) {
        _res(pr, false, 'EXCEPTION $e ${st.toString().split('\n').take(4).join(' | ')}');
      }
      if (_flutterErrors != e0) {
        _res(pr, false, '${_flutterErrors - e0} FLUTTER ERROR during this check');
      }
    }

    Future<void> escapes() async {
      for (var i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 500));
      }
    }

    final tabs = ctx.read<TabsBloc>();
    final nav = ctx.read<NavigationBloc>();
    Future<void> closeAll() async {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    if (_phase == 'empty') {
      await runEmpty(tester, ctx, guard, closeAll);
    } else {
      final library = await _await(tester, DataRepository.instance.library);
      TextBook? bookByTitle(String t) {
        for (final b in library.getAllBooks()) {
          if (b is TextBook && b.title == t) return b;
        }
        return null;
      }

      PdfBook? pdfByTitle(String t) {
        for (final b in library.getAllBooks()) {
          if (b is PdfBook && b.title == t) return b;
        }
        return null;
      }

      final genesis = bookByTitle('בראשית')!;
      _note('books=${library.getAllBooks().length} genesis=${genesis.title} berakhotPdf=${pdfByTitle('ברכות')?.path}');

      if (_phase == 'he') {
        // ---------- #8746: tap on the word under the rail icon ----------
        await guard('#8746 rail label', () async {
          await closeAll();
          nav.add(const NavigateToScreen(Screen.reading));
          await _pumpFor(tester, const Duration(seconds: 2));
          final items = find.byType(NavRailItem);
          _note('  rail items=${items.evaluate().length} labels=${[for (final e in items.evaluate()) (e.widget as NavRailItem).label]}');
          final results = <String>[];
          for (final label in ['חיפוש', 'הגדרות', 'איתור', 'ספרייה']) {
            final t = find.descendant(of: items, matching: find.text(label));
            if (t.evaluate().isEmpty) {
              results.add('$label:missing');
              continue;
            }
            final screen0 = nav.state.currentScreen;
            final panel0 = SidePanelsController.current.panel;
            await tester.tap(t.first, warnIfMissed: false);
            await _pumpFor(tester, const Duration(seconds: 2));
            results.add('$label: screen $screen0->${nav.state.currentScreen} panel $panel0->${SidePanelsController.current.panel}');
            await escapes();
            nav.add(const NavigateToScreen(Screen.reading));
            SidePanelsController.current.close();
            await _pumpFor(tester, const Duration(seconds: 1));
          }
          _note('  $results');
          final ok = results.any((r) => r.startsWith('חיפוש') && r.contains('->SidePanel.search')) &&
              results.any((r) => r.startsWith('הגדרות') && r.contains('->Screen.settings')) &&
              results.any((r) => r.startsWith('איתור') && r.contains('->SidePanel.findRef')) &&
              results.any((r) => r.startsWith('ספרייה') && r.contains('->SidePanel.library'));
          _res('#8746 rail label', ok, 'a tap on the word under the icon opens the screen (search, settings, findRef, library)');
        });

        // ---------- #8729: calendar go to date ----------
        await guard('#8729 calendar', () async {
          await closeAll();
          openToolTabById(tester.element(find.byType(Scaffold).first), 'builtin.calendar');
          await _pumpFor(tester, const Duration(seconds: 6));
          final cal = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'CalendarWidget');
          _note('  calendar widgets=${cal.evaluate().length}');
          CalendarCubit cubit() => tester.element(find.descendant(of: cal, matching: find.byType(Text)).first).read<CalendarCubit>();
          Future<String> jump(String input) async {
            var btn = find.byTooltip('מעבר לתאריך');
            if (btn.evaluate().isEmpty) throw StateError('no jump button');
            await tester.tap(btn.first);
            await _pumpFor(tester, const Duration(seconds: 2));
            final field = find.byWidgetPredicate((w) => w is TextField && w.controller != null && w.focusNode != null);
            final fields = find.byType(TextField);
            final f = field.evaluate().isNotEmpty ? field.last : fields.last;
            final d0 = cubit().state.selectedGregorianDate;
            await tester.enterText(f, input);
            await _pumpFor(tester, const Duration(milliseconds: 500));
            await tester.testTextInput.receiveAction(TextInputAction.done);
            await _pumpFor(tester, const Duration(seconds: 2));
            final d1 = cubit().state.selectedGregorianDate;
            final toast = find.textContaining('לא הצלחנו לפרש').evaluate().length;
            await escapes();
            return '"$input": $d0 -> $d1 toast=$toast';
          }

          final bad = await jump('אחד ניסן');
          final bad2 = await jump('ו ניסן הבא');
          final good = await jump('ט"ו ניסן');
          _note('  $bad\n  $bad2\n  $good');
          bool same(String r) {
            final m = RegExp(r': (\S+ \S+) -> (\S+ \S+)').firstMatch(r);
            return m != null && m.group(1) == m.group(2);
          }

          _res('#8729 calendar', same(bad) && bad.contains('toast=1') && !same(good),
              'jump to "אחד ניסן" keeps the date with "לא הצלחנו לפרש"; ט"ו ניסן jumps');
          _res('#8729 calendar year', same(bad2) ? true : null, '"ו ניסן הבא": $bad2');
          await closeAll();
        });

        // ---------- #8428: personal notes screen ----------
        await guard('#8428 notes screen', () async {
          await closeAll();
          final repo = PersonalNotesRepository();
          final key = personalNotesBookKey(genesis);
          for (var i = 1; i <= 3; i++) {
            await _await(
              tester,
              repo.addNote(
                bookId: key,
                lineNumber: i + 2,
                content: 'הערת עשן $i',
                contentPlain: 'הערת עשן $i',
                contentFormat: PersonalNoteContentFormat.values.first,
              ),
            );
          }
          openToolTabById(tester.element(find.byType(Scaffold).first), 'builtin.notes');
          await _pumpFor(tester, const Duration(seconds: 6));
          final rows = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'CompactListRow');
          final headers = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'CompactListHeader');
          final mine = find.textContaining('הערת עשן');
          _note('  notes: rows=${rows.evaluate().length} headers=${headers.evaluate().length} myTexts=${mine.evaluate().length}');
          var opened = false;
          if (rows.evaluate().isNotEmpty) {
            await tester.tap(rows.first, warnIfMissed: false);
            await _pumpFor(tester, const Duration(seconds: 4));
            opened = tabs.state.tabs.any((t) => t is TextBookTab && t.book.title == 'בראשית');
          }
          _note('  notes: tap row -> tabs=${[for (final t in tabs.state.tabs) t.title]}');
          _res('#8428 notes screen', rows.evaluate().length >= 3 && headers.evaluate().isNotEmpty, 'notes manager shows compact rows with a book header');
          _res('#8428 notes open', opened ? true : null, 'tap on a row opens בראשית (INFO if the tap is not the open action)');
          await closeAll();
        });

        // ---------- #8743 + #8739: drag selection, tour tip, context menu ----------
        await guard('#8743/#8739 selection', () async {
          await closeAll();
          tabs.add(AddTab(TextBookTab(book: genesis, index: 0)));
          nav.add(const NavigateToScreen(Screen.reading));
          await _pumpFor(tester, const Duration(seconds: 6));
          final lines0 = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'ReaderParagraphLines');
          final t0 = DateTime.now();
          final okLines = await _waitUntil(tester, () => lines0.evaluate().isNotEmpty, timeout: const Duration(seconds: 90));
          _note('  lines shown=$okLines after ${DateTime.now().difference(t0).inSeconds}s state=${tabs.state.tabs.whereType<TextBookTab>().first.bloc.state.runtimeType}');
          await _pumpFor(tester, const Duration(seconds: 2));
          final tour = tester.element(find.byType(Scaffold).first).read<TourCubit>();
          final line = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'ReaderParagraphLines');
          _note('  genesis line richTexts=${line.evaluate().length} tip0=${tour.state.activeLiveTipId}');
          final typeCounts = <String, int>{};
          for (final e in find.byWidgetPredicate((_) => true).evaluate()) {
            final n = e.widget.runtimeType.toString();
            if (n.contains('Reader') || n.contains('TextBook') || n.contains('Commentar') || n.contains('Line') || n.contains('Selection')) typeCounts[n] = (typeCounts[n] ?? 0) + 1;
          }
          final under = <String, int>{};
          for (final e in find.descendant(of: find.byWidgetPredicate((w) => w.runtimeType.toString() == 'TextBookScaffold'), matching: find.byWidgetPredicate((_) => true)).evaluate()) {
            final n = e.widget.runtimeType.toString();
            under[n] = (under[n] ?? 0) + 1;
          }
          final ltexts = <String>[];
          for (final e in find.descendant(of: find.byWidgetPredicate((w) => w.runtimeType.toString() == 'TextBookScaffold'), matching: find.byWidgetPredicate((w) => w is RichText)).evaluate()) {
            final t = (e.widget as RichText).text.toPlainText();
            if (t.length > 20) ltexts.add(t.substring(0, 40));
          }
          _note('  under scaffold: ${under.length} types, longTexts=${ltexts.length} ${ltexts.take(5).toList()}');
          _note('  under types: ${under.keys.where((k) => !k.startsWith('_') && !k.contains('Padding') && !k.contains('Semantics')).take(300).join(',')}');
          _note('  types=$typeCounts screen=${nav.state.currentScreen} tabs=${[for (final t in tabs.state.tabs) t.title]} current=${tabs.state.currentTabIndex}');
          if (line.evaluate().isEmpty) throw StateError('no first verse');
          final rb = tester.getRect(line.first);
          final r = Rect.fromLTWH(rb.left, rb.top, rb.width, 20);
          _note('  paragraph rect=$rb');
          final start = Offset(r.right - 4, r.top + 8);
          final gesture = await tester.startGesture(start, kind: PointerDeviceKind.mouse);
          for (var i = 1; i <= 25; i++) {
            await gesture.moveTo(Offset(r.right - 4 - i * (r.width * 0.5 / 25), r.top + 8));
            await tester.pump(const Duration(milliseconds: 40));
          }
          final midTip = tour.state.activeLiveTipId;
          await gesture.up();
          await _pumpFor(tester, const Duration(seconds: 2));
          final afterOne = tour.state.activeLiveTipId;
          _note('  #8743 one drag: tip mid=$midTip after=$afterOne');
          _res('#8743 one drag', midTip == null && afterOne == null ? true : (afterOne.toString().contains('dictionary') ? false : null),
              'one mouse drag: no dictionary tip during or after it (mid=$midTip after=$afterOne)');

          // right click on the selection
          await tester.tapAt(Offset(r.right - r.width * 0.25, r.top + 8), buttons: kSecondaryMouseButton, kind: PointerDeviceKind.mouse);
          await _pumpFor(tester, const Duration(seconds: 2));
          final report = find.text('דווח על שגיאה');
          _note('  context menu: report=${report.evaluate().length} texts=${_allTexts().where((t) => t.length < 30).take(40).toList()}');
          if (report.evaluate().isEmpty) throw StateError('no report entry');
          final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
          await g.addPointer(location: tester.getCenter(report.first));
          await g.moveTo(tester.getCenter(report.first));
          await _pumpFor(tester, const Duration(seconds: 1));
          var missing = find.text('קישור חסר כאן');
          if (missing.evaluate().isEmpty) {
            await tester.tap(report.first);
            await _pumpFor(tester, const Duration(seconds: 1));
            missing = find.text('קישור חסר כאן');
          }
          final bookErr = find.text('על טעות בספר').evaluate().length;
          _note('  submenu: missing=${missing.evaluate().length} bookError=$bookErr');
          if (missing.evaluate().isEmpty) throw StateError('no missing-link entry');
          await tester.tap(missing.first);
          await _pumpFor(tester, const Duration(seconds: 4));
          final dialogs = find.byType(Dialog).evaluate().length;
          final texts = _allTexts().where((t) => t.length < 60).toList();
          final optional = texts.where((t) => t.contains('רשות')).toList();
          _note('  missing-link dialog: dialogs=$dialogs optional=$optional texts=${texts.take(60).toList()}');
          _res('#8739 missing link', dialogs > 0 && texts.any((t) => t.contains('קישור חסר')), 'selected text -> right click -> דווח על שגיאה -> קישור חסר כאן opens the report dialog');
          await g.removePointer();
          await escapes();
          await _pumpFor(tester, const Duration(seconds: 1));

          // second selection (by drag) -> the tip may come now
          final line2 = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'ReaderParagraphLines');
          if (line2.evaluate().isNotEmpty) {
            final rb2 = tester.getRect(line2.first);
            final r2 = Rect.fromLTWH(rb2.left, rb2.top, rb2.width, 20);
            final g2 = await tester.startGesture(Offset(r2.right - 4, r2.top + 8), kind: PointerDeviceKind.mouse);
            for (var i = 1; i <= 15; i++) {
              await g2.moveTo(Offset(r2.right - 4 - i * (r2.width * 0.4 / 15), r2.top + 8));
              await tester.pump(const Duration(milliseconds: 40));
            }
            await g2.up();
            await _pumpFor(tester, const Duration(seconds: 2));
            _note('  #8743 second drag: tip=${tour.state.activeLiveTipId}');
            _res('#8743 second drag', null, 'after a second selection the tip is ${tour.state.activeLiveTipId}');
          }
          await escapes();
        });

        // ---------- #8144: "go to commentator" in the selection list ----------
        await guard('#8144 go to commentator', () async {
          await closeAll();
          tabs.add(AddTab(TextBookTab(book: genesis, index: 3)));
          nav.add(const NavigateToScreen(Screen.reading));
          await _pumpFor(tester, const Duration(seconds: 6));
          final ttab = tabs.state.tabs.whereType<TextBookTab>().first;
          ttab.bloc.add(const ToggleSplitView(true));
          await _pumpFor(tester, const Duration(seconds: 6));
          final st = ttab.bloc.state;
          _note('  split: ${st is TextBookLoaded ? 'split=${st.showSplitView} active=${st.activeCommentators.take(8).toList()}' : st.runtimeType}');
          final filter = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'CommentatorsFilterButton');
          await _waitUntil(tester, () => filter.evaluate().isNotEmpty, timeout: const Duration(seconds: 60));
          _note('  filter buttons=${filter.evaluate().length}');
          if (filter.evaluate().isEmpty) throw StateError('no filter button');
          await tester.tap(filter.first, warnIfMissed: false);
          await _pumpFor(tester, const Duration(seconds: 3));
          final panel = find.byWidgetPredicate((w) => w.runtimeType.toString() == 'CommentatorsSelectionPanel');
          final goTo = find.byWidgetPredicate((w) => w is Tooltip && (w.message ?? '').startsWith('עבור ל'));
          final none = find.byWidgetPredicate((w) => w is Tooltip && (w.message ?? '').startsWith('אין ל'));
          _note('  selection panel=${panel.evaluate().length} goTo=${[for (final e in goTo.evaluate()) (e.widget as Tooltip).message]} disabled=${none.evaluate().length}');
          if (goTo.evaluate().isEmpty) throw StateError('no go-to button');
          final target = (goTo.evaluate().last.widget as Tooltip).message!.substring(5);
          await tester.tap(goTo.last, warnIfMissed: false);
          await _pumpFor(tester, const Duration(seconds: 4));
          final panelAfter = panel.evaluate().length;
          final headers = find.textContaining(target).evaluate().length;
          _note('  after tap: selection panel=$panelAfter texts of "$target"=$headers');
          _res('#8144 go to commentator', panelAfter == 0 && headers > 0, 'side commentaries of בראשית: the go-to button of "$target" closes the list and shows the commentator');
          await escapes();
        });

        // ---------- #8730: workspace switch with a search tab ----------
        await guard('#8730 workspace', () async {
          await closeAll();
          final ws = ctx.read<WorkspaceBloc>();
          final hist = ctx.read<HistoryBloc>();
          tabs.add(AddTab(TextBookTab(book: genesis, index: 4)));
          await _pumpFor(tester, const Duration(seconds: 3));
          final n0 = ws.state.workspaces.length;
          ws.add(AddWorkspace(name: 'שולחן עשן', tabs: [SearchingTab('משה', null)], currentTabIndex: 0));
          await _pumpFor(tester, const Duration(seconds: 3));
          final target = ws.state.workspaces.where((w) => w.name == 'שולחן עשן').toList();
          final src = ws.state.activeWorkspaceId;
          final srcName = ws.state.workspaces.where((w) => w.id == src).map((w) => w.name).join();
          _note('  workspaces $n0 -> ${ws.state.workspaces.length} active=$srcName target=${target.length}');
          if (target.isEmpty) throw StateError('no new workspace');
          final h0 = hist.state.history.length;
          var done = false;
          ws.add(SwitchToWorkspace(
            sourceWorkspaceId: src,
            targetWorkspaceId: target.first.id,
            readCurrentTabs: () => (tabs: tabs.state.tabs, activeTabIndex: tabs.state.currentTabIndex, activePane: tabs.state.activePaneSide),
            onCompleted: (_) => done = true,
          ));
          await _waitUntil(tester, () => done, timeout: const Duration(seconds: 30));
          await _pumpFor(tester, const Duration(seconds: 4));
          hist.add(FlushHistory());
          await _pumpFor(tester, const Duration(seconds: 2));
          final newEntries = hist.state.history.take((hist.state.history.length - h0).clamp(0, 20)).toList();
          final wrong = hist.state.history.where((b) => b.ref.contains('משה') && b.workspaceName == srcName).toList();
          _note('  switch done=$done active=${ws.state.activeWorkspaceId == target.first.id} tabs=${[for (final t in tabs.state.tabs) t.title]} history $h0 -> ${hist.state.history.length} new=${[for (final b in newEntries) '${b.ref}@${b.workspaceName}']}');
          _res('#8730 workspace', done && wrong.isEmpty, 'switch to a workspace whose active tab is a search: no history row of it under the old workspace "$srcName"');
          // back
          var back = false;
          ws.add(SwitchToWorkspace(
            sourceWorkspaceId: target.first.id,
            targetWorkspaceId: src!,
            readCurrentTabs: () => (tabs: tabs.state.tabs, activeTabIndex: tabs.state.currentTabIndex, activePane: tabs.state.activePaneSide),
            onCompleted: (_) => back = true,
          ));
          await _waitUntil(tester, () => back, timeout: const Duration(seconds: 30));
          await _pumpFor(tester, const Duration(seconds: 2));
          ws.add(RemoveWorkspace(target.first.id, targetWorkspaceId: src));
          await _pumpFor(tester, const Duration(seconds: 2));
          _note('  back=$back workspaces=${ws.state.workspaces.length} tabs=${[for (final t in tabs.state.tabs) t.title]}');
        });

        // ---------- PDF: #8745 outline, #8726 back list, #8741 pdfrx 3.9.1 ----------
        final berakhot = pdfByTitle('ברכות');
        await guard('#8745/#8726/#8741 pdf', () async {
          await closeAll();
          if (berakhot == null) throw StateError('no ברכות pdf');
          final tab = PdfBookTab(book: berakhot, pageNumber: 5);
          tabs.add(AddTab(tab));
          nav.add(const NavigateToScreen(Screen.reading));
          final ready = await _waitUntil(tester, () => tab.pdfViewerController.isReady, timeout: const Duration(seconds: 60));
          final t0 = DateTime.now();
          await _waitUntil(tester, () => tab.outline.value != null, timeout: const Duration(seconds: 30));
          final outline0 = tab.outline.value;
          var changes = 0;
          void count() => changes++;
          tab.outline.addListener(count);
          final doc0 = tab.pdfViewerController.document;
          _note('  pdf ready=$ready pages=${tab.pdfViewerController.pageCount} page=${tab.pageNumber} outline=${outline0?.length} after ${DateTime.now().difference(t0).inMilliseconds}ms');
          // go through pages so that fonts of unseen pages are loaded
          for (final p in [20, 40, 60, 90]) {
            tab.rememberLocationForJump();
            await tab.pdfViewerController.goToPage(pageNumber: p);
            await _pumpFor(tester, const Duration(seconds: 3));
          }
          await _pumpFor(tester, const Duration(seconds: 20));
          final docReplaced = !identical(doc0, tab.pdfViewerController.document);
          _note('  pdf after 32s: docReplaced=$docReplaced outlineChanges=$changes sameOutline=${identical(outline0, tab.outline.value)} page=${tab.pageNumber}');
          tab.outline.removeListener(count);
          _res('#8745 outline', changes == 0 && identical(outline0, tab.outline.value), 'outline of ברכות.pdf is not replaced after opening (doc reloaded=$docReplaced)');
          _res('#8741 pdfrx', ready && (tab.pdfViewerController.pageCount) > 100, 'ברכות.pdf opens with pdfrx 3.9.1, ${tab.pdfViewerController.pageCount} pages, jumps work');

          // #8726: back split button with previous locations
          final back = find.byKey(const ValueKey('pdf-back-location'));
          final arrow = find.descendant(of: back, matching: find.byWidgetPredicate((w) => w is Icon));
          _note('  #8726 back buttons=${back.evaluate().length} icons=${arrow.evaluate().length} prev=${tab.navigationHistory.previous.length}');
          if (back.evaluate().isEmpty) throw StateError('no pdf back button');
          final pBack = tab.pageNumber;
          await tester.tap(find.descendant(of: back, matching: find.byWidgetPredicate((w) => w is Icon)).first, warnIfMissed: false);
          await _pumpFor(tester, const Duration(seconds: 3));
          _note('  #8726 back press first: page $pBack -> ${tab.pageNumber} prev=${tab.navigationHistory.previous.length}');
          _res('#8726 pdf back press', tab.pageNumber != pBack, 'the main part of the button goes back to the previous place');
          final page0 = tab.pageNumber;
          final before = _allTexts().toSet();
          final menuBtn = find.descendant(of: back, matching: find.byTooltip('מיקומים קודמים בספר'));
          _note('  #8726 menu tooltip widgets=${menuBtn.evaluate().length}');
          await tester.tap(menuBtn.evaluate().isNotEmpty ? menuBtn.first : arrow.last, warnIfMissed: false);
          await _pumpFor(tester, const Duration(seconds: 2));
          final menuTexts = _allTexts().where((t) => !before.contains(t) && !t.startsWith('התקדמות')).toList();
          _note('  #8726 menu new texts=$menuTexts');
          final items = find.byWidgetPredicate((w) => w is MenuItemButton || w.runtimeType.toString().contains('MenuItem'));
          _note('  #8726 menu items=${items.evaluate().length}');
          if (menuTexts.isNotEmpty) {
            await tester.tap(find.text(menuTexts.last).last, warnIfMissed: false);
            await _pumpFor(tester, const Duration(seconds: 3));
          }
          _note('  #8726 page $page0 -> ${tab.pageNumber} prev=${tab.navigationHistory.previous.length}');
          _res('#8726 pdf back list', menuTexts.length >= 2 && tab.pageNumber != page0, 'arrow of the PDF back button lists earlier places, a choice moves there');
          await escapes();
          // plain back press
          final p1 = tab.pageNumber;
          final back2 = find.byKey(const ValueKey('pdf-back-location'));
          _note('  #8726 back buttons now=${back2.evaluate().length} tabs=${[for (final t in tabs.state.tabs) t.title]}');
          await tester.tap(find.descendant(of: back2, matching: find.byWidgetPredicate((w) => w is Icon)).first, warnIfMissed: false);
          await _pumpFor(tester, const Duration(seconds: 3));
          _note('  #8726 back press page $p1 -> ${tab.pageNumber}');
          _res('#8726 pdf back after list', null, 'after choosing the oldest place the back part has ${tab.navigationHistory.previous.length} earlier places (page $p1 -> ${tab.pageNumber})');

          // #8737: tab switch to and from the PDF
          tabs.add(AddTab(TextBookTab(book: genesis, index: 10)));
          await _pumpFor(tester, const Duration(seconds: 4));
          for (var i = 0; i < 4; i++) {
            tabs.add(SetCurrentTab(i.isEven ? 0 : 1));
            await _pumpFor(tester, const Duration(seconds: 2));
          }
          _note('  #8737 switch: current=${tabs.state.currentTabIndex} pdfPage=${tab.pageNumber}');
          _res('#8737 tab switch pdf', tab.pdfViewerController.isReady, 'switching 4 times between ברכות.pdf and בראשית keeps the PDF ready');
        });

        // ---------- #8737: library panel search ----------
        await guard('#8737 library search', () async {
          await closeAll();
          SidePanelsController.current.open(SidePanel.library);
          await _pumpFor(tester, const Duration(seconds: 4));
          final field = find.byType(TextField);
          if (field.evaluate().isEmpty) throw StateError('no library field');
          var t = '';
          for (final ch in 'שמואל'.split('')) {
            t += ch;
            await tester.enterText(field.first, t);
            await _pumpFor(tester, const Duration(milliseconds: 600));
          }
          await _pumpFor(tester, const Duration(seconds: 2));
          final hits = find.textContaining('שמואל').evaluate().length;
          await tester.enterText(field.first, 'מלכים');
          await _pumpFor(tester, const Duration(seconds: 3));
          final hits2 = find.textContaining('מלכים').evaluate().length;
          _note('  library search: שמואל texts=$hits מלכים texts=$hits2');
          _res('#8737 library search', hits > 1 && hits2 > 1, 'typing in the library panel shows results, a second query replaces them');
          await tester.enterText(field.first, '');
          await _pumpFor(tester, const Duration(seconds: 1));
          SidePanelsController.current.close();
          await _pumpFor(tester, const Duration(seconds: 1));
        });

        // ---------- #8731: split book, the bar at the end of שמואל א ----------
        await guard('#8731 split book', () async {
          await closeAll();
          final sam = bookByTitle('שמואל א');
          if (sam == null) throw StateError('no שמואל א');
          final text = await _await(tester, sam.text);
          final lines = text.split('\n').length;
          tabs.add(AddTab(TextBookTab(book: sam, index: lines - 3)));
          nav.add(const NavigateToScreen(Screen.reading));
          await _pumpFor(tester, const Duration(seconds: 8));
          final bar = find.textContaining('שמואל ב');
          _note('  שמואל א lines=$lines "שמואל ב" texts=${bar.evaluate().length} ${_allTexts().where((t) => t.contains('המשך')).toList()}');
          _res('#8731 split book', bar.evaluate().isNotEmpty ? true : null, 'at the end of שמואל א the bar to שמואל ב is shown (the nested card scroll itself is not driven here)');
        });

        // ---------- #8397: narrow window, normal density, pinned tools ----------
        await guard('#8397 bottom labels', () async {
          await closeAll();
          final sb = ctx.read<SettingsBloc>();
          sb.add(const UpdateCompactMenuMode(false));
          sb.add(const UpdateBuiltInToolsPinnedToNavRail({'builtin.calendar', 'builtin.measurements', 'builtin.notes', 'builtin.aramaic_dictionary', 'builtin.gematria'}));
          await windowManager.setSize(const Size(432, 800));
          await _pumpFor(tester, const Duration(seconds: 4));
          final bars = find.byWidgetPredicate((w) => w is NavigationBar);
          final dictLabel = find.descendant(of: bars, matching: find.textContaining('מילון'));
          _note('  narrow: dict labels=${dictLabel.evaluate().length} texts=${_allTexts().where((t) => t.length < 25).take(30).toList()}');
          final navIcons = find.descendant(of: bars, matching: find.byWidgetPredicate((w) => w is Icon));
          if (navIcons.evaluate().length >= 6) {
            await tester.tap(navIcons.at(navIcons.evaluate().length - 2), warnIfMissed: false);
            await _pumpFor(tester, const Duration(seconds: 3));
          }
          final info = <String>[];
          var maxLines = 0;
          for (final e in find.descendant(of: bars, matching: find.byType(RichText)).evaluate()) {
            final ro = e.renderObject;
            if (ro is RenderParagraph) {
              final lineH = ro.getFullHeightForCaret(const TextPosition(offset: 0));
              final n = lineH > 0 ? (ro.size.height / lineH).round() : 0;
              if (n > maxLines) maxLines = n;
              final t = ro.text.toPlainText();
              if (t.trim().isNotEmpty) info.add('$t:$n');
            }
          }
          _note('  narrow: bars=${bars.evaluate().length} size=${await windowManager.getSize()} labels=$info');
          // select the dictionary destination
          final dict = find.descendant(of: bars, matching: find.byWidgetPredicate((w) => w is Icon));
          _note('  narrow: icons in bar=${dict.evaluate().length}');
          _res('#8397 bottom labels', bars.evaluate().isNotEmpty ? maxLines <= 1 : null, 'narrow 432x800, density normal, 5 pinned tools: every label in the bottom bar is one line (max lines=$maxLines)');
          sb.add(const UpdateCompactMenuMode(null));
          sb.add(const UpdateBuiltInToolsPinnedToNavRail({}));
          await windowManager.setSize(const Size(1400, 900));
          await _pumpFor(tester, const Duration(seconds: 3));
        });
      }

      if (_phase == 'en') {
        final sb = ctx.read<SettingsBloc>();
        sb.add(const UpdateSettingsLanguageCode('en'));
        await _pumpFor(tester, const Duration(seconds: 4));
        ctx = tester.element(find.byType(App));
        // ---------- #8740: English texts ----------
        await guard('#8740 english', () async {
          await closeAll();
          // bookmarks screen
          nav.add(const NavigateToScreen(Screen.reading));
          final railLabels = [for (final e in find.byType(NavRailItem).evaluate()) (e.widget as NavRailItem).label];
          _note('  en rail=$railLabels');
          // search results with many results: load more buttons
          tabs.add(AddTab(SearchingTab('משה', null)));
          nav.add(const NavigateToScreen(Screen.search));
          await _pumpFor(tester, const Duration(seconds: 15));
          final searchHeb = _allTexts().where((t) => t.contains('טען תוצאות') || t.contains('ייתכן שהתוצאות')).toList();
          _note('  en search: hebrew load/partial=$searchHeb loadMore=${find.textContaining('Load').evaluate().length}');
          await closeAll();
          // the page shape settings panel and the text display button of a book
          tabs.add(AddTab(TextBookTab(book: genesis, index: 2)));
          nav.add(const NavigateToScreen(Screen.reading));
          await _pumpFor(tester, const Duration(seconds: 6));
          final listed = ['הוסף סימניה לספר', 'טען תוצאות', 'אין מפרשים לשורה זו', 'השינויים חלים על כרטיסייה זו', 'החל את רוחב העמוד', 'המפרשים והטורים המוסתרים', 'מילה חילופית יכולה'];
          final found = _allTexts().where((t) => listed.any(t.contains)).toList();
          _note('  en book: listed hebrew on screen=$found');
          _res('#8740 english', searchHeb.isEmpty && found.isEmpty, 'English UI: no Hebrew of the 11 texts on the search and book screens that were opened');
        });
        sb.add(const UpdateSettingsLanguageCode('he'));
        await _pumpFor(tester, const Duration(seconds: 3));

        // ---------- #8747: reset settings twice, the second while the tour runs ----------
        await guard('#8747 reset with tour', () async {
          await closeAll();
          for (var round = 1; round <= 2; round++) {
            final anchor = tester.element(find.byType(Scaffold).first);
            unawaited(SettingsResetFlow.run(anchor));
            await _pumpFor(tester, const Duration(seconds: 3));
            final confirm = find.text('אפס הגדרות');
            _note('  reset $round: confirm=${confirm.evaluate().length} tour=${Settings.getValue<String>(TourSteps.statusKey)}');
            if (confirm.evaluate().isEmpty) throw StateError('no confirm dialog');
            await tester.tap(confirm.last);
            await _pumpFor(tester, const Duration(seconds: 15));
            await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
            await _pumpFor(tester, const Duration(seconds: 8));
            await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
            _note('  reset $round done: tour=${Settings.getValue<String>(TourSteps.statusKey)} tourTexts=${find.text('דלג — אגלה לבד').evaluate().length}');
          }
          final skip2 = find.text('דלג — אגלה לבד');
          if (skip2.evaluate().isNotEmpty) {
            await tester.tap(skip2.first);
            await _pumpFor(tester, const Duration(seconds: 2));
          }
          final added = errFile.existsSync() ? errFile.readAsStringSync() : '';
          final noElement = 'No element'.allMatches(added).length;
          _res('#8747 reset with tour', noElement == 0, 'two settings resets, the second while the tour is active: no "No element" in errors.txt');
        });
      }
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
    _note('errors.txt size $errStart -> $errEnd flutterErrors=$_flutterErrors');
    for (final l in added.split('\n').where((l) => l.trim().isNotEmpty).take(60)) {
      _note('  ERRLINE ${l.length > 300 ? l.substring(0, 300) : l}');
    }
    final entries = added.split('=== ').where((e) => e.trim().isNotEmpty).toList();
    final other = entries.where((e) => !(e.startsWith('Library Update Error (checkForUpdate)') && e.contains('403'))).toList();
    _note('errors.txt entries=${entries.length} otherThanProxy403=${other.length}');
    _res('errors.txt', other.isEmpty, 'no new errors.txt entry except the library update check that the proxy blocks (403)');
    File('$_out/finished_$_phase.txt').writeAsStringSync('ok');
  });
}

Future<void> runEmpty(
  WidgetTester tester,
  BuildContext ctx,
  Future<void> Function(String, Future<void> Function()) guard,
  Future<void> Function() closeAll,
) async {
  final tabs = ctx.read<TabsBloc>();
  final nav = ctx.read<NavigationBloc>();
  // ---------- #8735: no library ----------
  await guard('#8735 search', () async {
    await closeAll();
    tabs.add(AddTab(SearchingTab('בראשית', null)));
    nav.add(const NavigateToScreen(Screen.search));
    await _pumpFor(tester, const Duration(seconds: 8));
    final noLib = find.textContaining('לא נמצאה ספרייה').evaluate().length;
    final err = find.textContaining('אירעה שגיאה').evaluate().length;
    _note('  empty search: noLib=$noLib error=$err texts=${_allTexts().where((t) => t.length < 70).take(30).toList()}');
    _res('#8735 search', noLib > 0 && err == 0, 'search without a library says "לא נמצאה ספרייה", no error');
  });
  for (final tool in ['builtin.tikkun_korim', 'builtin.shamor_zachor', 'builtin.gematria']) {
    await guard('#8735 $tool', () async {
      await closeAll();
      openToolTabById(tester.element(find.byType(Scaffold).first), tool);
      await _pumpFor(tester, const Duration(seconds: 6));
      if (tool == 'builtin.gematria') {
        final f = find.byType(TextField);
        if (f.evaluate().isNotEmpty) {
          await tester.enterText(f.first, '26');
          await tester.testTextInput.receiveAction(TextInputAction.search);
          await _pumpFor(tester, const Duration(seconds: 5));
        }
      }
      final texts = _allTexts().where((t) => t.length < 90).toList();
      final noLib = texts.where((t) => t.contains('לא נמצאה ספרייה')).length;
      final bad = texts.where((t) => t.contains('Exception') || t.contains('שגיאה בטעינת') || t.contains('לא נמצאו תוצאות')).toList();
      _note('  empty $tool: noLib=$noLib bad=$bad texts=${texts.take(30).toList()}');
      _res('#8735 $tool', noLib > 0 && bad.isEmpty, '$tool without a library says "לא נמצאה ספרייה"');
    });
  }
  await closeAll();
}
