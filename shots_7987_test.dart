// Local-only harness for the #7961 real-app repro (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/gestures.dart';
import 'package:positioned_sliver_list/positioned_list.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/shortcuts/shortcut_validator.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/library/view/library_daf_yomi.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search/view/search_dialog.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/alt_toc_sidebar_view.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/splited_view/splited_view_screen.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/app_top_bar.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/utils/navigation/open_book.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _scen = String.fromEnvironment('SCEN', defaultValue: 'ABC');
const _height = int.fromEnvironment('HEIGHT', defaultValue: 900);
const _suffix = String.fromEnvironment('SUFFIX');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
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
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

Rect? _rectOf(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
  return ro.localToGlobal(Offset.zero) & ro.size;
}

String _cut(String s, [int n = 40]) {
  final t = s.replaceAll(RegExp('<[^>]*>'), '').replaceAll('\n', ' ').trim();
  return t.length > n ? t.substring(0, n) : t;
}

String _view() => [
  if (find.byType(CombinedView).evaluate().isNotEmpty) 'CombinedView',
  if (find.byType(PageShapeScreen).evaluate().isNotEmpty) 'PageShapeScreen',
  if (find.byType(SplitedViewScreen).evaluate().isNotEmpty) 'SplitedViewScreen',
].join('+');

TextBookTab? _currentTab(BuildContext ctx) {
  final t = ctx.read<TabsBloc>().state.currentTab;
  return t is TextBookTab ? t : null;
}

void _record(WidgetTester tester, BuildContext ctx, String tag, {int? target}) {
  final tab = _currentTab(ctx);
  if (tab == null) {
    _note('$tag: current tab is ${ctx.read<TabsBloc>().state.currentTab.runtimeType}');
    return;
  }
  final p = tab.lines.position.value;
  _note('$tag: book="${tab.book.title}" view=${_view()} tab.index=${tab.index} target=$target '
      'readingAnchor=(line ${tab.readingAnchor.line}, frac ${tab.readingAnchor.intraLineFraction.toStringAsFixed(3)}, align ${tab.readingAnchor.alignment})');
  _note('$tag: position topLine=${p?.topLine} frac=${p?.intraLineFraction.toStringAsFixed(3)} '
      'visibleLines=${p?.visibleLines.take(8).toList()} isTarget=${p?.isTarget} hint=${p?.viewHint} '
      'window=${p?.windowFirstLine}..${p?.windowLastLine}');
  // ignore: invalid_use_of_internal_member
  final items = tab.lines.positionsListener.itemPositions.value.toList()
    ..sort((a, b) => a.itemLeadingEdge.compareTo(b.itemLeadingEdge));
  final st0 = tab.bloc.state;
  final lastItem = items.isEmpty ? null : items.last;
  _note('$tag: last visible item ${lastItem?.index}:${lastItem?.itemLeadingEdge.toStringAsFixed(3)}..${lastItem?.itemTrailingEdge.toStringAsFixed(3)} '
      'bookLines=${st0 is TextBookLoaded ? st0.content.length : null} (last line index ${st0 is TextBookLoaded ? st0.content.length - 1 : null})');
  _note('$tag: itemPositions(top 8)=${items.take(8).map((i) => '${i.index}:${i.itemLeadingEdge.toStringAsFixed(3)}..${i.itemTrailingEdge.toStringAsFixed(3)}').toList()}');
  final st = tab.bloc.state;
  if (st is TextBookLoaded) {
    _note('$tag: bloc visibleIndices=${st.visibleIndices.take(8).toList()} currentTitle="${st.currentTitle}" '
        'showLeftPane=${st.showLeftPane} showSplitView=${st.showSplitView}');
    for (final i in [...st.visibleIndices.take(6), if (target != null) target]) {
      if (i >= 0 && i < st.content.length && st.isContentLineLoaded(i)) {
        _note('$tag:   content[$i]="${_cut(st.content[i], 50)}"');
      }
    }
    if (target != null) {
      for (var i = target - 3; i < target; i++) {
        if (i >= 0 && st.isContentLineLoaded(i)) _note('$tag:   before-target content[$i]="${_cut(st.content[i], 50)}"');
      }
    }
  } else {
    _note('$tag: bloc state=${st.runtimeType}');
  }
  final titles = <String>[
    for (final e in find.descendant(of: find.byType(AppTopBarTitle), matching: find.byType(RichText)).evaluate())
      (e.widget as RichText).text.toPlainText(),
  ];
  _note('$tag: top bar title texts=$titles');
  final tips = <String>{
    for (final e in find.byType(Tooltip).evaluate())
      if (((e.widget as Tooltip).message ?? '').contains(tab.book.title)) (e.widget as Tooltip).message!,
  };
  _note('$tag: tooltips with book title=$tips');
  // השורות הגלויות על המסך: RichText ארוכים מספיק באזור הקורא, לפי y.
  final rows = <(double, double, String)>[];
  for (final e in find.byType(RichText).evaluate()) {
    final r = _rectOf(e);
    if (r == null || r.height < 8 || r.bottom < 120 || r.top > _height || r.width < 250) continue;
    final t = (e.widget as RichText).text.toPlainText();
    if (t.trim().length < 12) continue;
    rows.add((r.top, r.left, t));
  }
  rows.sort((a, b) => a.$1.compareTo(b.$1));
  for (final r in rows.take(8)) {
    _note('$tag:   screen y=${r.$1.round()} x=${r.$2.round()} "${_cut(r.$3)}"');
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  final n = '$name$_suffix';
  final texts = _texts();
  _note('$n: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'dialogs=${find.byType(Dialog).evaluate().length} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $n window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$n.txt').writeAsStringSync(n);
  final done = File('$_dir/done_$n.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

Future<void> _settleAndRecord(WidgetTester tester, BuildContext ctx, String tag, {int? target}) async {
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _record(tester, ctx, '$tag@1.5s', target: target);
  await _pumpFor(tester, const Duration(milliseconds: 2500));
  _record(tester, ctx, '$tag@4s', target: target);
}

Future<void> _waitBookLoaded(WidgetTester tester, BuildContext ctx, String title) async {
  final ok = await _waitUntil(tester, () {
    final t = _currentTab(ctx);
    return t != null && t.book.title.contains(title) && t.bloc.state is TextBookLoaded;
  }, timeout: const Duration(seconds: 60));
  _note('book "$title" loaded=$ok tabs=${[for (final t in ctx.read<TabsBloc>().state.tabs) '${t.runtimeType}:${t.title}']}');
}


Future<void> _probeToc(BuildContext ctx, String needle) async {
  final tab = _currentTab(ctx);
  if (tab == null) return;
  final book = tab.book;
  final provToc = flattenToc(await book.tableOfContents);
  final st = tab.bloc.state;
  final stateToc = st is TextBookLoaded ? flattenToc(st.tableOfContents) : const <TocEntry>[];
  final lines = (await book.text).split('\n');
  String strip(String s) => s.replaceAll(RegExp('<[^>]*>'), '').trim();
  _note('PROBE ${book.title}: lines=${lines.length} providerToc=${provToc.length} stateToc=${stateToc.length} '
      'stateContent=${st is TextBookLoaded ? st.content.length : null}');
  for (final (name, toc) in [('provider', provToc), ('state', stateToc)]) {
    final hist = <int, int>{};
    var shown = 0;
    for (final e in toc) {
      if (e.text.trim().isEmpty || e.index < 0) continue;
      int? off;
      for (var d = 0; d <= 12 && off == null; d++) {
        for (final k in [e.index + d, e.index - d]) {
          if (k >= 0 && k < lines.length && strip(lines[k]) == strip(e.text)) { off = k - e.index; break; }
        }
      }
      hist[off ?? 999] = (hist[off ?? 999] ?? 0) + 1;
      if ((off ?? 999) != 0 && shown < 6) {
        shown++;
        _note('PROBE $name mismatch: "${e.text}" index=${e.index} level=${e.level} line@index="${e.index < lines.length ? _cut(lines[e.index]) : '-'}" realOffset=$off');
      }
    }
    _note('PROBE $name offset histogram (heading line - toc index): $hist');
    for (final e in toc.where((e) => e.text.contains(needle))) {
      _note('PROBE $name entry "${e.text}" index=${e.index} level=${e.level} parent="${e.parent?.text}"');
    }
  }
  for (var i = 1230; i < 1242 && i < lines.length && needle == 'לד'; i++) {
    _note('PROBE line[$i]="${_cut(lines[i], 50)}"');
  }
}


Future<void> _trace(WidgetTester tester, BuildContext ctx, String tag, String title, int tgt) async {
  final start = DateTime.now();
  String? last;
  while (DateTime.now().difference(start) < const Duration(milliseconds: 4500)) {
    await tester.pump(const Duration(milliseconds: 5));
    final tab = _currentTab(ctx);
    if (tab == null || !tab.book.title.contains(title)) continue;
    final p = tab.lines.position.value;
    // ignore: invalid_use_of_internal_member
    final items = tab.lines.positionsListener.itemPositions.value.toList()
      ..sort((a, b) => a.itemLeadingEdge.compareTo(b.itemLeadingEdge));
    final st = tab.bloc.state;
    final at005 = items.where((i) => i.itemLeadingEdge <= 0.05 && i.itemTrailingEdge > 0.05).map((i) => i.index).firstOrNull;
    final line = 'state=${st.runtimeType} tab.index=${tab.index} pos=${p?.topLine}/${p?.isTarget} pending=${tab.lines.hasPendingTarget} nav=${tab.lines.isNavigating} '
        'itemAt5%=$at005 first=${items.isEmpty ? null : '${items.first.index}:${items.first.itemLeadingEdge.toStringAsFixed(3)}'} '
        'vis=${st is TextBookLoaded ? st.visibleIndices.take(3).toList() : null} title=${st is TextBookLoaded ? st.currentTitle : null} '
        'loaded=${st is TextBookLoaded ? '${st.isContentLineLoaded(at005 ?? 0)}' : null} '
        'tgt$tgt=${items.where((i) => i.index == tgt).map((i) => i.itemLeadingEdge.toStringAsFixed(3)).firstOrNull} '
        'items=${items.length} leftPane=${st is TextBookLoaded ? st.showLeftPane : null} size=${tester.view.physicalSize}';
    if (line != last) {
      _note('$tag +${DateTime.now().difference(start).inMilliseconds}ms $line');
      last = line;
    }
  }
}


Future<void> _alt(WidgetTester tester, LogicalKeyboardKey key, {bool ctrl = false}) async {
  if (ctrl) await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.sendKeyDownEvent(LogicalKeyboardKey.altLeft);
  await tester.sendKeyEvent(key);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.altLeft);
  if (ctrl) await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await _pumpFor(tester, const Duration(milliseconds: 1500));
}

String _pos(BuildContext ctx) {
  final t = _currentTab(ctx);
  final p = t?.lines.position.value;
  final h = t?.lines.history.value;
  final st = t?.bloc.state;
  return 'top=${p?.topLine} index=${t?.index} title="${st is TextBookLoaded ? st.currentTitle : null}" '
      'back=${h?.back?.line} forward=${h?.forward?.line} focus=${FocusManager.instance.primaryFocus?.debugLabel ?? FocusManager.instance.primaryFocus?.context?.widget.runtimeType}';
}

Future<void> _jump(WidgetTester tester, BuildContext ctx, int line) async {
  final t = _currentTab(ctx)!;
  await t.lines.scrollToLine(line);
  await _pumpFor(tester, const Duration(milliseconds: 1500));
}

Rect? _readerRect() {
  final f = find.descendant(of: find.byType(CombinedView), matching: find.byType(ScrollablePositionedList));
  if (f.evaluate().isEmpty) return null;
  return _rectOf(f.evaluate().first);
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7987 location shortcuts', timeout: Timeout.none, (tester) async {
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
    _note('scen=$_scen paths lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(Size(1400, _height.toDouble()));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    // מצב נקי: ברירות המחדל של שני הקיצורים.
    settings.add(UpdateShortcut(ShortcutValidator.previousPdfLocationKey, 'alt+arrowleft'));
    settings.add(const UpdateShortcut(ShortcutValidator.nextPdfLocationKey, ''));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('shortcuts prev=${settings.state.shortcuts[ShortcutValidator.previousPdfLocationKey]} next="${settings.state.shortcuts[ShortcutValidator.nextPdfLocationKey]}"');
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    // ---------------- S: settings rows ----------------
    if (_scen.contains('S')) {
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.settings));
      await _pumpFor(tester, const Duration(seconds: 3));
      final tabLabel = find.text('קיצורי מקשים');
      _note('S: settings tab label found=${tabLabel.evaluate().length}');
      await tester.tap(tabLabel.first);
      await _pumpFor(tester, const Duration(seconds: 3));
      final row = find.textContaining('למיקום הקודם');
      final scrollables = find.byType(Scrollable);
      for (var i = 0; i < 60 && row.evaluate().isEmpty; i++) {
        await tester.drag(scrollables.last, const Offset(0, -300), warnIfMissed: false);
        await _pumpFor(tester, const Duration(milliseconds: 300));
      }
      if (row.evaluate().isNotEmpty) {
        await tester.ensureVisible(row.first);
        await _pumpFor(tester, const Duration(milliseconds: 600));
        final r = _rectOf(row.evaluate().first);
        if (r != null && r.top > 450) {
          await tester.drag(scrollables.last, Offset(0, -(r.top - 350)), warnIfMissed: false);
          await _pumpFor(tester, const Duration(seconds: 1));
        }
      }
      final rows = _texts().where((t) => t.contains('למיקום') || t.contains('(PDF)')).toList();
      _note('S: rows with "למיקום"/"(PDF)" = $rows');
      for (final e in find.textContaining('למיקום').evaluate()) {
        _note('S: rect "${(e.widget as Text).data}" = ${_rectOf(e)}');
      }
      await _shot(tester, 'settings_shortcuts');
      final addBtn = find.text('הוסף קיצור');
      for (var i = 0; i < 80 && addBtn.evaluate().isEmpty; i++) {
        await tester.drag(scrollables.last, const Offset(0, -300), warnIfMissed: false);
        await _pumpFor(tester, const Duration(milliseconds: 300));
      }
      _note('S2: add buttons=${addBtn.evaluate().length}');
      if (addBtn.evaluate().isNotEmpty) {
        await tester.ensureVisible(addBtn.last);
        final btn = find.ancestor(of: addBtn.last, matching: find.byType(ActionButton));
        _note('S2: ActionButton ancestors=${btn.evaluate().length}');
        if (btn.evaluate().isNotEmpty) {
          (btn.evaluate().first.widget as ActionButton).onPressed?.call();
        } else {
          await tester.tap(addBtn.last, warnIfMissed: false);
        }
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      _note('S2: pick dialog open=${find.text('בחר פעולה להוספת קיצור').evaluate().length}');
      final fwd = find.textContaining('מעבר קדימה למיקום');
      final lists = find.byType(ListView);
      for (var i = 0; i < 30 && fwd.evaluate().isEmpty && lists.evaluate().isNotEmpty; i++) {
        await tester.drag(lists.last, const Offset(0, -150), warnIfMissed: false);
        await _pumpFor(tester, const Duration(milliseconds: 300));
      }
      if (fwd.evaluate().isNotEmpty) {
        await tester.ensureVisible(fwd.first);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      for (final e in find.textContaining('למיקום').evaluate()) {
        _note('S2: rect "${(e.widget as Text).data}" = ${_rectOf(e)}');
      }
      _note('S2: dialogs=${find.byType(Dialog).evaluate().length} texts with (PDF)=${_texts().where((t) => t.contains('(PDF)')).toList()}');
      await _shot(tester, 'settings_forward');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(seconds: 1));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    // ---------------- K: keys in a text book ----------------
    if (_scen.contains('K')) {
      await _openByTitle(tester, ctx, 'בראשית');
      await _waitBookLoaded(tester, ctx, 'בראשית');
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('K view=${_view()} ${_pos(ctx)}');
      await _jump(tester, ctx, 600);
      _note('K1 after jump 600: ${_pos(ctx)}');
      await _alt(tester, LogicalKeyboardKey.arrowLeft);
      _note('K1 after Alt+Left: ${_pos(ctx)}');
      await _alt(tester, LogicalKeyboardKey.arrowRight);
      _note('K1 after Alt+Right (forward unset): ${_pos(ctx)}');

      // פוקוס בתוך הטקסט (לחיצה על הקורא)
      final rr = _readerRect();
      _note('K2 reader rect=$rr');
      if (rr != null) {
        await tester.tapAt(rr.center, kind: PointerDeviceKind.mouse);
        await _pumpFor(tester, const Duration(milliseconds: 800));
      }
      await _jump(tester, ctx, 900);
      _note('K2 focus-in-text, after jump 900: ${_pos(ctx)}');
      await _alt(tester, LogicalKeyboardKey.arrowLeft);
      _note('K2 after Alt+Left: ${_pos(ctx)}');

      // אחרי בחירת טקסט (גרירה בעכבר)
      if (rr != null) {
        await _jump(tester, ctx, 1200);
        final g = await tester.startGesture(rr.center + const Offset(200, 0), kind: PointerDeviceKind.mouse);
        await g.moveBy(const Offset(-150, 0));
        await _pumpFor(tester, const Duration(milliseconds: 200));
        await g.moveBy(const Offset(-150, 20));
        await g.up();
        await _pumpFor(tester, const Duration(milliseconds: 800));
        _note('K3 after drag-select, jump 1200: ${_pos(ctx)}');
        await _alt(tester, LogicalKeyboardKey.arrowLeft);
        _note('K3 after Alt+Left: ${_pos(ctx)}');
      }

      // קדימה מוגדר ע"י המשתמש
      settings.add(const UpdateShortcut(ShortcutValidator.nextPdfLocationKey, 'alt+arrowright'));
      await _pumpFor(tester, const Duration(seconds: 1));
      await _alt(tester, LogicalKeyboardKey.arrowRight);
      _note('K4 forward=alt+arrowright, after Alt+Right: ${_pos(ctx)}');
      settings.add(const UpdateShortcut(ShortcutValidator.nextPdfLocationKey, ''));

      // קיצור חזרה מותאם: Ctrl+Alt+Left; Alt+Left לבד לא חוזר
      await _jump(tester, ctx, 1500);
      settings.add(const UpdateShortcut(ShortcutValidator.previousPdfLocationKey, 'ctrl+alt+arrowleft'));
      await _pumpFor(tester, const Duration(seconds: 1));
      await _alt(tester, LogicalKeyboardKey.arrowLeft);
      _note('K5 prev=ctrl+alt+arrowleft, after plain Alt+Left: ${_pos(ctx)}');
      await _alt(tester, LogicalKeyboardKey.arrowLeft, ctrl: true);
      _note('K5 after Ctrl+Alt+Left: ${_pos(ctx)}');
      settings.add(const UpdateShortcut(ShortcutValidator.previousPdfLocationKey, 'alt+arrowleft'));
      await _pumpFor(tester, const Duration(seconds: 1));

      // Alt+↑/↓ (#7995 / קטעים) עדיין עובד
      final before = _pos(ctx);
      await _alt(tester, LogicalKeyboardKey.arrowDown);
      _note('K6 Alt+Down segment: before {$before} after {${_pos(ctx)}}');

      // שדה טקסט: חיפוש בתוך הספר
      final field = find.byType(TextField);
      _note('K7 text fields on screen=${field.evaluate().length}');
      final st = _currentTab(ctx)!.bloc.state;
      if (st is TextBookLoaded && !st.showLeftPane) {
        _currentTab(ctx)!.bloc.add(const ToggleLeftPane(true));
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      await _jump(tester, ctx, 300);
      final fields = find.byType(EditableText);
      _note('K7 editable texts=${fields.evaluate().length}');
      if (fields.evaluate().isNotEmpty) {
        final ef = fields.evaluate().first;
        final et = ef.widget as EditableText;
        await tester.tap(find.byWidget(et), warnIfMissed: false);
        await _pumpFor(tester, const Duration(milliseconds: 500));
        et.controller.text = 'אבג דהו זחט';
        et.controller.selection = const TextSelection.collapsed(offset: 8);
        await _pumpFor(tester, const Duration(milliseconds: 500));
        _note('K7 in field: caret=${et.controller.selection.baseOffset} ${_pos(ctx)}');
        await _alt(tester, LogicalKeyboardKey.arrowLeft);
        _note('K7 after Alt+Left in field: caret=${et.controller.selection.baseOffset} text="${et.controller.text}" ${_pos(ctx)}');
        et.controller.text = '';
      }
      await _shot(tester, 'text_book_after_keys');
    }

    // ---------------- P: page shape ----------------
    if (_scen.contains('P')) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      await _openByTitle(tester, ctx, 'ברכות');
      await _waitBookLoaded(tester, ctx, 'ברכות');
      _currentTab(ctx)!.bloc.add(const TogglePageShapeView(true, remember: false));
      await _pumpFor(tester, const Duration(seconds: 4));
      _note('P view=${_view()} ${_pos(ctx)}');
      await _jump(tester, ctx, 800);
      await _pumpFor(tester, const Duration(seconds: 2));
      _note('P after jump 800: ${_pos(ctx)}');
      await _alt(tester, LogicalKeyboardKey.arrowLeft);
      await _pumpFor(tester, const Duration(seconds: 1));
      _note('P after Alt+Left: ${_pos(ctx)}');
      await _alt(tester, LogicalKeyboardKey.arrowRight);
      _note('P after Alt+Right (unset): ${_pos(ctx)}');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
Future<void> _openByTitle(WidgetTester tester, BuildContext ctx, String title) async {
  // פתיחה מתוך הספרייה דרך openBook, כמו לחיצה על ספר בעץ הספרייה.
  final library = await DataRepository.instance.library;
  final all = library.getAllBooks().whereType<TextBook>().toList();
  var books = all.where((b) => b.title == title).toList();
  if (books.isEmpty) {
    final words = title.split(' ');
    books = all.where((b) => words.every(b.title.contains)).toList()
      ..sort((a, b) => a.title.length.compareTo(b.title.length));
    _note('open "$title": candidates=${books.take(8).map((b) => '${b.title}#${b.id}').toList()}');
  }
  _note('open "$title": ${books.length} ids=${books.map((b) => b.id).toList()}');
  if (!ctx.mounted) return;
  openBook(ctx, books.first, 0, '');
  await _pumpFor(tester, const Duration(seconds: 2));
}

