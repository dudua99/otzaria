// Local-only harness for the #7961 real-app repro (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/gestures.dart';
import 'package:positioned_sliver_list/positioned_list.dart';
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

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7961 jump landing repro', timeout: Timeout.none, (tester) async {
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
    _note('scen=$_scen height=$_height paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    // ---------------- A: daf yomi ----------------
    if (_scen.contains('A')) {
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 3));
      final dafTip = find.byWidgetPredicate((w) => w is Tooltip && (w.message ?? '').startsWith('פתח דף יומי'));
      _note('A: daf yomi tooltips=${dafTip.evaluate().map((e) => (e.widget as Tooltip).message).toList()}');
      final tip = dafTip.evaluate().isEmpty ? '' : (dafTip.evaluate().first.widget as Tooltip).message!;
      if (tip.isNotEmpty && !const bool.fromEnvironment('SKIPA1')) {
        await tester.tap(find.descendant(of: dafTip.first, matching: find.byType(InkWell)).first, warnIfMissed: false);
        await _waitBookLoaded(tester, ctx, '');
        await _settleAndRecord(tester, ctx, 'A[$tip]');
        await _shot(tester, 'A_after_jump');
      }
      if (!tip.contains('ערכין לד')) {
        // אותו מסלול כמו הלחיצה: onDafYomiTap של LibraryDafYomi.
        tabs.add(CloseAllTabs());
        ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
        await _pumpFor(tester, const Duration(seconds: 3));
        final w = tester.widget<LibraryDafYomi>(find.byType(LibraryDafYomi).first);
        _note('A2: calling LibraryDafYomi.onDafYomiTap("ערכין", "לד") (same callback as the button)');
        w.onDafYomiTap('ערכין', 'לד');
        await _trace(tester, ctx, 'TRACE A2', 'ערכין', 1239);
        await _waitBookLoaded(tester, ctx, 'ערכין');
        await _settleAndRecord(tester, ctx, 'A2[ערכין לד.]');
        await _probeToc(ctx, 'לד');
        await _shot(tester, 'A_arachin_34');
        await _wheel(tester, -150);
        await _settleAndRecord(tester, ctx, 'A2-wheel-up-150');
      }
    }

    // ---------------- B: alt-toc heading + Tur ----------------
    if (_scen.contains('B')) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final lib = ctx.read<NavigationBloc>();
      lib.add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      await _openByTitle(tester, ctx, 'שולחן ערוך אורח חיים');
      await _waitBookLoaded(tester, ctx, 'שולחן ערוך אורח חיים');
      await _pumpFor(tester, const Duration(seconds: 3));
      var tab = _currentTab(ctx)!;
      final st = tab.bloc.state as TextBookLoaded;
      if (!st.showLeftPane) {
        tab.bloc.add(const ToggleLeftPane(true));
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      final altTab = find.descendant(of: find.byType(Tab), matching: find.text('כותרות'));
      _note('B: "כותרות" tab labels=${altTab.evaluate().length}');
      await tester.tap(altTab.first, warnIfMissed: false);
      await _pumpFor(tester, const Duration(seconds: 3));
      final field = find.descendant(of: find.byType(AltTocSidebarView), matching: find.byType(TextField));
      _note('B: alt-toc search fields=${field.evaluate().length}');
      await tester.enterText(field.first, 'דיני הבורר');
      await _pumpFor(tester, const Duration(seconds: 3));
      final entry = find.descendant(
        of: find.byType(AltTocSidebarView),
        matching: find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText().contains('שיט') && w.text.toPlainText().contains('הבורר')),
      );
      final entryText = find.descendant(
        of: find.byType(AltTocSidebarView),
        matching: find.byWidgetPredicate((w) => w is Text && (w.data ?? '').contains('הבורר')),
      );
      _note('B: entries rich=${entry.evaluate().map((e) => (e.widget as RichText).text.toPlainText()).toList()} '
          'text=${entryText.evaluate().map((e) => (e.widget as Text).data).toList()}');
      final tapTarget = entry.evaluate().isNotEmpty ? entry.first : entryText.first;
      await tester.tap(tapTarget, warnIfMissed: false);
      await _settleAndRecord(tester, ctx, 'B[סימן שיט]');
      await _shot(tester, 'B_after_jump');
      tab = _currentTab(ctx)!;
      final tur = find.byTooltip('פתח את טור באותו סימן');
      _note('B: Tur buttons=${tur.evaluate().length}');
      if (tur.evaluate().isNotEmpty) {
        await tester.tap(tur.first, warnIfMissed: false);
        await _waitBookLoaded(tester, ctx, 'טור');
        await _settleAndRecord(tester, ctx, 'B_tur');
        await _shot(tester, 'B_tur');
      }
    }

    // ---------------- C: search result in a new tab ----------------
    if (_scen.contains('C')) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      final navItem = find.ancestor(of: find.text('חיפוש').first, matching: find.byType(NavRailItem));
      final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
      await tester.tap(navBtn.first);
      final up = await _waitUntil(tester, () => find.byType(SearchDialog).evaluate().isNotEmpty, timeout: const Duration(seconds: 20));
      _note('C: search dialog open=$up');
      final exact = find.descendant(of: find.byType(SearchDialog), matching: find.text('מדויק'));
      if (exact.evaluate().isNotEmpty) {
        await tester.tap(exact.first);
        await _pumpFor(tester, const Duration(seconds: 1));
      }
      final qField = find.descendant(of: find.byType(SearchDialog), matching: find.byType(EditableText));
      await tester.tap(qField.first);
      await tester.enterText(qField.first, 'והאופה');
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.tap(find.byKey(const ValueKey('search-dialog-submit')).first);
      await _pumpFor(tester, const Duration(seconds: 10));
      final card = find.byWidgetPredicate((w) =>
          (w is Text && (w.data ?? '').contains('שבת, דף עד:')) ||
          (w is RichText && w.text.toPlainText().contains('שבת, דף עד:')));
      _note('C: tabs=${[for (final t in tabs.state.tabs) '${t.runtimeType}:${t.title}']} cards with "שבת, דף עד:"=${card.evaluate().length}');
      if (card.evaluate().isNotEmpty) {
        final ink = find.ancestor(of: card.first, matching: find.byType(InkWell));
        _note('C: InkWell ancestors=${ink.evaluate().length} doubleTap=${ink.evaluate().map((e) => (e.widget as InkWell).onDoubleTap != null).toList()}');
        final target = ink.evaluate().firstWhere((e) => (e.widget as InkWell).onDoubleTap != null, orElse: () => ink.evaluate().first);
        _note('C: invoking the card InkWell.onDoubleTap (the double-click callback, _openResultLocation)');
        (target.widget as InkWell).onDoubleTap!();
        await _trace(tester, ctx, 'TRACE C', 'שבת', 1853);
        await _waitBookLoaded(tester, ctx, 'שבת');
        await _settleAndRecord(tester, ctx, 'C[שבת עד:]');
        await _probeToc(ctx, 'עד');
        await _shot(tester, 'C_after_jump');
        await _wheel(tester, -150);
        await _settleAndRecord(tester, ctx, 'C-wheel-up-150');
        await _wheel(tester, 300);
        await _settleAndRecord(tester, ctx, 'C-wheel-down-300');
      }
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

Future<void> _wheel(WidgetTester tester, double dy) async {
  final list = find.descendant(of: find.byType(CombinedView), matching: find.byType(ScrollablePositionedList)).first;
  final center = tester.getCenter(list);
  final pointer = TestPointer(77, PointerDeviceKind.mouse);
  await tester.sendEventToBinding(pointer.hover(center));
  await tester.sendEventToBinding(pointer.scroll(Offset(0, dy)));
  _note('wheel dy=$dy at $center');
  await _pumpFor(tester, const Duration(milliseconds: 1500));
}
