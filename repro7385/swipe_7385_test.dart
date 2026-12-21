// Local-only harness for the #7961 real-app repro (never committed).
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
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
import 'package:otzaria/tabs/utils/tab_swipe_log.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';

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

Future<void> _waitBookLoaded(WidgetTester tester, BuildContext ctx, String title) async {
  final ok = await _waitUntil(tester, () {
    final t = _currentTab(ctx);
    return t != null && t.book.title.contains(title) && t.bloc.state is TextBookLoaded;
  }, timeout: const Duration(seconds: 60));
  _note('book "$title" loaded=$ok tabs=${[for (final t in ctx.read<TabsBloc>().state.tabs) '${t.runtimeType}:${t.title}']}');
}

Future<TextBook> _book(String title) async {
  final library = await DataRepository.instance.library;
  final all = library.getAllBooks().whereType<TextBook>().toList();
  final exact = all.where((b) => b.title == title).toList();
  if (exact.isNotEmpty) return exact.first;
  final words = title.split(' ');
  final c = all.where((b) => words.every(b.title.contains)).toList()..sort((a, b) => a.title.length.compareTo(b.title.length));
  _note('book "$title" candidates=${c.take(5).map((b) => b.title).toList()}');
  return c.first;
}

PageController? _tabsController() {
  for (final e in find.byType(PageView).evaluate()) {
    final pv = e.widget as PageView;
    final c = pv.controller;
    if (c != null && c.hasClients && c.positions.length == 1 && pv.scrollDirection == Axis.horizontal) {
      final r = _rectOf(e);
      if (r != null && r.width > 900) return c;
    }
  }
  return null;
}

Future<void> _swipe(WidgetTester tester, BuildContext ctx, String tag, {required int events, required int stepMs, double dx = 723, double dy = 39, int gapMs = 0}) async {
  final tabs = ctx.read<TabsBloc>();
  if (tabs.state.currentTabIndex != 0) {
    tabs.add(const SetCurrentTab(0));
    await _pumpFor(tester, const Duration(seconds: 2));
  }
  final c = _tabsController();
  _note('$tag: controller=${c != null} page=${c?.page} viewport=${c?.position.viewportDimension} current=${tabs.state.currentTabIndex}');
  final before = TabSwipeLog.of(tabs).length;
  final pz = TabSwipeLog.panZoomOf(tabs).length;
  final center = const Offset(640, 450);
  final hr = HitTestResult();
  WidgetsBinding.instance.hitTestInView(hr, center, tester.view.viewId);
  if (false) _note('$tag: hit path=${hr.path.take(60).map((h) => h.target.runtimeType.toString()).where((s) => !s.startsWith('RenderSemantics') && s != 'RenderPadding' && s != 'RenderRepaintBoundary').toList()}');
  final g = await tester.createGesture(kind: PointerDeviceKind.trackpad);
  final t0 = DateTime.now();
  final sw = Stopwatch()..start();
  final emits = <String>[];
  final sub = tabs.stream.listen((st) => emits.add('${sw.elapsedMilliseconds}ms idx=${st.currentTabIndex} uc=${st.updateCounter} same=${identical(st.tabs, tabs.state.tabs)}'));
  final acts = <String>[];
  void posListener() {
    final pos = c?.position;
    if (pos is ScrollPositionWithSingleContext) {
      final a = pos.activity.runtimeType.toString();
      if (acts.isEmpty || !acts.last.contains(a)) acts.add('${sw.elapsedMilliseconds}ms ${pos.pixels.toStringAsFixed(0)} $a');
    }
  }
  c?.addListener(posListener);
  await g.panZoomStart(center, timeStamp: sw.elapsed);
  final pages = <String>[];
  final frameGaps = <int>[];
  var last = DateTime.now();
  for (var i = 1; i <= events; i++) {
    await g.panZoomUpdate(center, pan: Offset(dx * i / events, dy * i / events), timeStamp: sw.elapsed);
    await tester.pump(Duration(milliseconds: stepMs));
    if (_scen.contains('F')) await tester.pump(Duration(milliseconds: stepMs));
    final now = DateTime.now();
    frameGaps.add(now.difference(last).inMilliseconds);
    last = now;
    pages.add('$i:${c?.page?.toStringAsFixed(3)}');
  }
  if (gapMs > 0) await _pumpFor(tester, Duration(milliseconds: gapMs));
  await g.panZoomEnd(timeStamp: sw.elapsed);
  _note('$tag: wall ms=${DateTime.now().difference(t0).inMilliseconds} real gaps between updates(ms)=$frameGaps');
  _note('$tag: page progress=$pages');
  await _pumpFor(tester, const Duration(seconds: 2));
  c?.removeListener(posListener);
  await sub.cancel();
  _note('$tag: bloc emissions during gesture=$emits');
  _note('$tag: position activity changes=$acts');
  final log = TabSwipeLog.of(tabs);
  final pzl = TabSwipeLog.panZoomOf(tabs);
  _note('$tag: tabSwipes new=${log.skip(before).toList()}');
  _note('$tag: panZoom new=${pzl.length > pz ? pzl.skip(pz).toList() : pzl.isEmpty ? [] : [pzl.last]}');
  _note('$tag: current after=${tabs.state.currentTabIndex}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7385 trackpad swipe in page shape', timeout: Timeout.none, (tester) async {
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
    await windowManager.setSize(const Size(1280, 900));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    final a = await _book(_scen.contains('T') ? 'ברכות' : 'שולחן ערוך אורח חיים');
    final b = await _book('בראשית');
    openBook(ctx, a, 300, '');
    await _waitBookLoaded(tester, ctx, a.title);
    openBook(ctx, b, 10, '');
    await _waitBookLoaded(tester, ctx, 'בראשית');
    tabs.add(const SetCurrentTab(0));
    await _pumpFor(tester, const Duration(seconds: 3));
    final tab0 = tabs.state.tabs[0] as TextBookTab;
    for (final mode in ['regular', 'pageShape']) {
      tab0.bloc.add(TogglePageShapeView(mode == 'pageShape', remember: false));
      await _pumpFor(tester, const Duration(seconds: 6));
      final st = tab0.bloc.state as TextBookLoaded;
      _note('[$mode] view=${_view()} showPageShapeView=${st.showPageShapeView} commentators=${st.activeCommentators.length}');
      for (var k = 0; k < 2; k++) {
        await _swipe(tester, ctx, '[$mode#$k] 25x15ms', events: 25, stepMs: 15);
        await _swipe(tester, ctx, '[$mode#$k] 25x15ms gap70', events: 25, stepMs: 15, gapMs: 70);
      }
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
