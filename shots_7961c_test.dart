// Local-only harness for #7961 scenario B verification after #8031 (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:otzaria/navigation/view/tab_visuals.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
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


String _tabsSummary(BuildContext ctx) => [
  for (final t in ctx.read<TabsBloc>().state.tabs)
    if (t is TextBookTab)
      '${t.book.title}@${t.index}"${liveTabTitleOf(t)?.value ?? t.currentTitle.value}"'
    else
      '${t.runtimeType}:${t.title}',
].join(' | ');

/// מיקום קצר לבדיקה: מה שהמשתמש רואה כמיקום הנוכחי.
String _loc(BuildContext ctx) {
  final tab = _currentTab(ctx);
  if (tab == null) return 'no text tab';
  final st = tab.bloc.state;
  final titles = <String>[
    for (final e in find.descendant(of: find.byType(AppTopBarTitle), matching: find.byType(RichText)).evaluate())
      (e.widget as RichText).text.toPlainText(),
  ];
  return 'book="${tab.book.title}" view=${_view()} index=${tab.index} '
      'currentTitle="${st is TextBookLoaded ? st.currentTitle : null}" '
      'tabTooltip="${liveTabTitleOf(tab)?.value}" topBar=$titles fontSize=${st is TextBookLoaded ? st.fontSize : null}';
}

final _results = <String>[];

void _check(String tag, String what, String actual, String expect) {
  final ok = actual.contains(expect);
  final line = '${ok ? 'OK  ' : 'FAIL'} $tag: $what expected "$expect" actual "$actual"';
  _results.add(line);
  _note('CHECK $line');
}

Finder _inActive(BuildContext ctx, Finder f) {
  final tab = _currentTab(ctx);
  final host = find.byWidgetPredicate((w) => w is TextBookViewerBloc && identical(w.tab, tab));
  return find.descendant(of: host, matching: f);
}

Future<void> _ensureAltToc(WidgetTester tester, BuildContext ctx) async {
  final tab = _currentTab(ctx)!;
  final st = tab.bloc.state as TextBookLoaded;
  if (!st.showLeftPane) {
    tab.bloc.add(const ToggleLeftPane(true));
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  final altTab = _inActive(ctx, find.descendant(of: find.byType(Tab), matching: find.text('כותרות')));
  if (altTab.evaluate().isEmpty) {
    _note('no "כותרות" tab (view=${_view()})');
    return;
  }
  await tester.tap(altTab.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(seconds: 2));
}

/// קפיצה דרך לשונית "כותרות": איתור [query] ולחיצה על השורה שמכילה [mark].
Future<bool> _jumpHeading(WidgetTester tester, BuildContext ctx, String query, String mark) async {
  await _ensureAltToc(tester, ctx);
  final field = _inActive(ctx, find.descendant(of: find.byType(AltTocSidebarView), matching: find.byType(TextField)));
  if (field.evaluate().isEmpty) {
    _note('jump "$mark": no alt-toc field');
    return false;
  }
  await tester.tap(field.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(milliseconds: 300));
  await tester.enterText(field.first, query);
  await _pumpFor(tester, const Duration(seconds: 1));
  final tf = tester.widget<TextField>(field.first);
  if (tf.controller != null && tf.controller!.text != query) {
    _note('jump "$mark": enterText did not apply ("${tf.controller!.text}"), setting controller + onChanged');
    tf.controller!.text = query;
    tf.onChanged?.call(query);
  }
  await _pumpFor(tester, const Duration(seconds: 2));
  bool has(String s) => s.contains(mark);
  final rich = _inActive(ctx, find.byType(AltTocSidebarView));
  final richRows = find.descendant(
    of: rich,
    matching: find.byWidgetPredicate((w) => w is RichText && has(w.text.toPlainText())),
  );
  final text = find.descendant(
    of: rich,
    matching: find.byWidgetPredicate((w) => w is Text && has(w.data ?? '')),
  );
  final names = [
    ...richRows.evaluate().map((e) => (e.widget as RichText).text.toPlainText()),
    ...text.evaluate().map((e) => (e.widget as Text).data),
  ];
  _note('jump "$mark": entries=$names');
  if (names.isEmpty) {
    final cur = _currentTab(ctx);
    final hosts = find.byWidgetPredicate((w) => w is TextBookViewerBloc).evaluate().map((e) => (e.widget as TextBookViewerBloc).tab.book.title).toList();
    final sidebars = find.byType(AltTocSidebarView).evaluate().length;
    final fieldText = field.evaluate().map((e) => (e.widget as TextField).controller?.text).toList();
    final rows = find.descendant(of: rich, matching: find.byType(RichText)).evaluate().map((e) => _cut((e.widget as RichText).text.toPlainText(), 30)).take(12).toList();
    _note('jump "$mark" DEBUG: current=${cur?.book.title} hosts=$hosts sidebarsAll=$sidebars scopedSidebar=${rich.evaluate().length} fields=${field.evaluate().length} fieldText=$fieldText rows=$rows');
    return false;
  }
  await tester.tap(richRows.evaluate().isNotEmpty ? richRows.first : text.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(milliseconds: 4000));
  return true;
}

Future<void> _pressTur(WidgetTester tester, BuildContext ctx, String tag) async {
  final tur = _inActive(ctx, find.byTooltip('פתח את טור באותו סימן'));
  _note('$tag: Tur buttons=${tur.evaluate().length}');
  if (tur.evaluate().isEmpty) {
    _results.add('N/A  $tag: no Tur button (view=${_view()})');
    return;
  }
  await tester.tap(tur.first, warnIfMissed: false);
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  await _waitBookLoaded(tester, ctx, 'טור');
  await _pumpFor(tester, const Duration(milliseconds: 3000));
  final loc = _loc(ctx);
  _note('$tag: after Tur: $loc');
  _note('$tag: tabs=${_tabsSummary(ctx)}');
  _check(tag, 'Tur', loc, 'שיט');
}

Future<void> _backToShulchanAruch(WidgetTester tester, BuildContext ctx) async {
  final tabs = ctx.read<TabsBloc>();
  final i = tabs.state.tabs.indexWhere((t) => t is TextBookTab && t.book.title.contains('שולחן ערוך'));
  if (i < 0) {
    _note('no ShA tab: ${_tabsSummary(ctx)}');
    return;
  }
  tabs.add(SetCurrentTab(i));
  await _pumpFor(tester, const Duration(seconds: 3));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7961c scenario B matrix', timeout: Timeout.none, (tester) async {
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
    _note('scen=$_scen height=$_height lib=$libPath');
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
    const views = String.fromEnvironment('VIEWS', defaultValue: 'regular,continuous,pageshape');
    const sizes = String.fromEnvironment('SIZES', defaultValue: '1.0,1.25,1.5');
    for (final view in views.split(',')) {
      for (final scale in sizes.split(',').map(double.parse)) {
        final cfg = '$view@${(scale * 100).round()}%';
        tabs.add(CloseAllTabs());
        await _pumpFor(tester, const Duration(seconds: 2));
        ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
        await _pumpFor(tester, const Duration(seconds: 2));
        await _openByTitle(tester, ctx, 'שולחן ערוך אורח חיים');
        await _waitBookLoaded(tester, ctx, 'שולחן ערוך, אורח חיים');
        await _pumpFor(tester, const Duration(seconds: 2));
        final bloc = _currentTab(ctx)!.bloc;
        bloc.add(UpdateFontSize(25 * scale));
        if (view == 'continuous') bloc.add(const ToggleContinuousReadingMode(true));
        if (view == 'pageshape') bloc.add(const TogglePageShapeView(true));
        if (view == 'regular') {
          bloc.add(const ToggleContinuousReadingMode(false));
          bloc.add(const TogglePageShapeView(false));
        }
        await _pumpFor(tester, const Duration(seconds: 4));
        final st = bloc.state;
        _note('$cfg: opened ${_loc(ctx)} continuous=${st is TextBookLoaded ? st.continuousReadingMode : null} '
            'pageShape=${st is TextBookLoaded ? st.showPageShapeView : null}');

        // B1: fresh jump to שיט, then Tur (no Tur tab yet).
        if (await _jumpHeading(tester, ctx, 'דיני הבורר', 'שיט')) {
          final loc = _loc(ctx);
          _note('$cfg B1 after jump: $loc');
          _record(tester, ctx, '$cfg B1');
          _check('$cfg B1', 'location', loc, 'שיט');
          if (scale == 1.0) await _shot(tester, 'B1_${view}_jump');
          await _pressTur(tester, ctx, '$cfg B1');
          if (scale == 1.0) await _shot(tester, 'B1_${view}_tur');
        } else {
          _results.add('N/A  $cfg B1: heading not found');
        }

        // B2/B3: a Tur tab is already open at שיט; jump far away first, then to שיט, then Tur.
        for (final (name, query, mark) in [
          ('B2', 'דין המבשל בשבת', 'שיח]'),
          ('B3', 'האסורים והמותרים בחנוכה', 'תרע]'),
        ]) {
          await _backToShulchanAruch(tester, ctx);
          if (!await _jumpHeading(tester, ctx, query, mark)) {
            _results.add('N/A  $cfg $name: "$mark" not found');
            continue;
          }
          _note('$cfg $name at "$mark": ${_loc(ctx)}');
          if (!await _jumpHeading(tester, ctx, 'דיני הבורר', 'שיט')) continue;
          final loc = _loc(ctx);
          _note('$cfg $name after jump to שיט: $loc');
          _check('$cfg $name', 'location', loc, 'שיט');
          _note('$cfg $name tabs before Tur: ${_tabsSummary(ctx)}');
          await _pressTur(tester, ctx, '$cfg $name');
          if (scale == 1.0 && name == 'B2') await _shot(tester, 'B2_${view}_tur');
        }
      }
    }
    _note('RESULTS:\n${_results.join('\n')}');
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
  bookOpenCoordinatorOf(ctx).openBook(books.first, 0, '', ignoreHistory: true);
  await _pumpFor(tester, const Duration(seconds: 2));
}
