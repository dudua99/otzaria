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

void _hl(BuildContext ctx, String tag) {
  final tab = _currentTab(ctx);
  final st = tab?.bloc.state;
  if (st is! TextBookLoaded) {
    _note('$tag: no loaded tab');
    return;
  }
  _note('$tag: book="${tab!.book.title}" highlightText="${st.highlightText}" highlightRange=${st.highlightRange} '
      'highlightedLine=${st.highlightedLine} selectedIndex=${st.selectedIndex} pinpoint=${st.pinpointHighlightIndex}/"${st.pinpointHighlightText}" '
      'searchText="${st.searchText}" visible=${st.visibleIndices.take(6).toList()}');
}

List<(Rect, String)> _rowsWith(String needle) {
  final out = <(Rect, String)>[];
  for (final e in find.byType(SmartTextWidget).evaluate()) {
    final r = _rectOf(e);
    final t = (e.widget as SmartTextWidget).text;
    if (r != null && t.contains(needle)) out.add((r, t));
  }
  if (out.isNotEmpty) return out;
  for (final e in find.byType(RichText).evaluate()) {
    final r = _rectOf(e);
    if (r == null || r.width < 200) continue;
    final t = (e.widget as RichText).text.toPlainText();
    if (t.contains(needle)) out.add((r, t));
  }
  return out;
}

int _menuItemTexts(String tag) {
  final labels = ['העתק', 'הערה', 'קישורים', 'מפרשים'];
  final found = <String>[];
  for (final l in labels) {
    for (final e in find.byWidgetPredicate((w) => (w is Text && (w.data ?? '').startsWith(l))).evaluate()) {
      final r = _rectOf(e);
      found.add('${(e.widget as Text).data}@${r?.topLeft}');
    }
  }
  _note('$tag: menu-like texts=$found');
  return found.length;
}

Future<void> _rightClick(WidgetTester tester, Offset p, String tag) async {
  _note('$tag: hover then right-click at $p');
  final g = await tester.createGesture(kind: PointerDeviceKind.mouse, buttons: kSecondaryMouseButton);
  await g.addPointer(location: p - const Offset(40, 10));
  await _pumpFor(tester, const Duration(milliseconds: 300));
  for (var i = 1; i <= 8; i++) {
    await g.moveTo(p - Offset(40 - 5.0 * i, 10 - 1.25 * i));
    await tester.pump(const Duration(milliseconds: 40));
  }
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _note('$tag: overlays before click: tooltips/popups texts=${find.byType(Overlay).evaluate().length}');
  await g.down(p);
  await tester.pump(const Duration(milliseconds: 80));
  await g.up();
  await g.removePointer();
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _menuItemTexts(tag);
}

Future<void> _leftClick(WidgetTester tester, Offset p) async {
  final g = await tester.startGesture(p, kind: PointerDeviceKind.mouse);
  await tester.pump(const Duration(milliseconds: 60));
  await g.up();
  await g.removePointer();
  await _pumpFor(tester, const Duration(milliseconds: 800));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('#7965 highlighted paragraph right-click repro', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack.toString().split('\n').take(25).join('\n')}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('scen=$_scen paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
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

    if (_scen.contains('S')) {
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      final navItem = find.ancestor(of: find.text('חיפוש').first, matching: find.byType(NavRailItem));
      final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
      await tester.tap(navBtn.first);
      final up = await _waitUntil(tester, () => find.byType(SearchDialog).evaluate().isNotEmpty, timeout: const Duration(seconds: 20));
      _note('S: search dialog open=$up');
      final qField = find.descendant(of: find.byType(SearchDialog), matching: find.byType(EditableText));
      await tester.tap(qField.first);
      await tester.enterText(qField.first, 'למה פרשה זו סתומה');
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.tap(find.byKey(const ValueKey('search-dialog-submit')).first);
      await _pumpFor(tester, const Duration(seconds: 12));
      final cards = find.byWidgetPredicate((w) =>
          (w is Text && (w.data ?? '').contains('רש"י')) ||
          (w is RichText && w.text.toPlainText().contains('רש"י על בראשית')));
      _note('S: tabs=${[for (final t in tabs.state.tabs) '${t.runtimeType}:${t.title}']} rashi cards=${cards.evaluate().map((e) => e.widget is Text ? (e.widget as Text).data : (e.widget as RichText).text.toPlainText()).take(10).toList()}');
      if (cards.evaluate().isNotEmpty) {
        final ink = find.ancestor(of: cards.first, matching: find.byType(InkWell));
        final target = ink.evaluate().firstWhere((e) => (e.widget as InkWell).onDoubleTap != null, orElse: () => ink.evaluate().first);
        _note('S: invoking result InkWell.onDoubleTap');
        (target.widget as InkWell).onDoubleTap!();
        await _waitBookLoaded(tester, ctx, 'רש"י');
        await _pumpFor(tester, const Duration(seconds: 5));
        _hl(ctx, 'S opened');
        for (final e in find.byType(RichText).evaluate()) {
          final r = _rectOf(e);
          final t = (e.widget as RichText).text.toPlainText();
          if (r == null || t.trim().length < 15 || r.top < 100) continue;
          _note('S: RichText ${r.topLeft} ${r.size} "${_cut(t, 50)}"');
        }
        final st0 = _currentTab(ctx)!.bloc.state as TextBookLoaded;
        for (final i in st0.visibleIndices.take(8)) {
          if (st0.isContentLineLoaded(i)) _note('S: content[$i]="${_cut(st0.content[i], 70)}"');
        }
        for (final e in find.byType(SmartTextWidget).evaluate()) {
          final r = _rectOf(e);
          final rt = find.descendant(of: find.byElementPredicate((x) => x == e), matching: find.byType(RichText)).evaluate();
          _note('S: SmartText $r "${_cut((e.widget as SmartTextWidget).text, 40)}" rt=${rt.length}');
        }
        final rows = _rowsWith('ויחי יעקב');
        if (rows.isNotEmpty) {
          final hr = HitTestResult();
          WidgetsBinding.instance.hitTestInView(hr, rows.first.$1.center, tester.view.viewId);
          _note('S: hit path=${hr.path.take(40).map((h) => h.target.runtimeType.toString()).toList()}');
        }
        _note('S: rows with "סתומה"=${rows.map((r) => '${r.$1} "${_cut(r.$2, 60)}"').toList()}');
        if (rows.isNotEmpty) {
          final c = rows.first.$1.center;
          await _rightClick(tester, c, 'S rc1');
          await _shot(tester, 'S_rc1');
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await _pumpFor(tester, const Duration(seconds: 1));
          _hl(ctx, 'S after esc');
          await _rightClick(tester, c, 'S rc2');
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await _pumpFor(tester, const Duration(seconds: 1));
          // קליק שמאלי במקום אחר ואז שוב ימני
          final others = _rowsWith('').where((r) => (r.$1.center.dy - c.dy).abs() > 80 && r.$1.top > 150).toList();
          if (others.isNotEmpty) {
            await _leftClick(tester, others.first.$1.center);
            _hl(ctx, 'S after left-click elsewhere');
            final rows2 = _rowsWith('ויחי יעקב');
            if (rows2.isNotEmpty) await _rightClick(tester, rows2.first.$1.center, 'S rc3');
            await tester.sendKeyEvent(LogicalKeyboardKey.escape);
            await _pumpFor(tester, const Duration(seconds: 1));
            // בחירת טקסט בגרירה על הדיבור ואז קליק ימני על הבחירה
            final r = _rowsWith('ויחי יעקב').first.$1;
            final a = Offset(r.right - 20, r.top + 12);
            final b = Offset(r.right - 260, r.top + 12);
            final dg = await tester.startGesture(a, kind: PointerDeviceKind.mouse);
            await tester.pump(const Duration(milliseconds: 50));
            for (var i = 1; i <= 12; i++) {
              await dg.moveTo(Offset.lerp(a, b, i / 12)!);
              await tester.pump(const Duration(milliseconds: 30));
            }
            await dg.up();
            await dg.removePointer();
            await _pumpFor(tester, const Duration(milliseconds: 800));
            _hl(ctx, 'S after drag-select');
            final st1 = _currentTab(ctx)!.bloc.state as TextBookLoaded;
            _note('S: selectedTextForNote="${st1.selectedTextForNote}" start=${st1.selectedTextStart} end=${st1.selectedTextEnd}');
            await _rightClick(tester, Offset.lerp(a, b, 0.5)!, 'S rc4 (on selection)');
            await _shot(tester, 'S_rc4');
            await tester.sendKeyEvent(LogicalKeyboardKey.escape);
            await _pumpFor(tester, const Duration(seconds: 1));
            await tester.sendKeyEvent(LogicalKeyboardKey.escape);
            await _pumpFor(tester, const Duration(seconds: 1));
          }
        }
      }
    }
    if (_scen.contains('R')) {
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      final library = await DataRepository.instance.library;
      final all = library.getAllBooks().whereType<TextBook>().toList();
      final cands = all.where((b) => b.title.contains('מגילה וחנוכה')).toList();
      _note('R: candidates=${cands.map((b) => '${b.title}#${b.id}').toList()}');
      final book = cands.firstWhere((b) => b.title.contains('הלכות מגילה וחנוכה') && !b.title.contains('על'), orElse: () => cands.first);
      final toc = flattenToc(await book.tableOfContents);
      final p4 = toc.where((e) => e.text.contains('פרק ד')).toList();
      _note('R: book=${book.title} toc פרק ד=${p4.map((e) => '${e.text}@${e.index}').toList()}');
      final lines = (await book.text).split('\n');
      final idx = p4.first.index + 1;
      _note('R: line[$idx]="${_cut(lines[idx], 60)}" line[${idx + 1}]="${_cut(lines[idx + 1], 60)}"');
      openBook(ctx, book, idx, '');
      await _waitBookLoaded(tester, ctx, 'מגילה');
      await _pumpFor(tester, const Duration(seconds: 5));
      _hl(ctx, 'R opened');
      final h1 = _cut(lines[idx], 25);
      final h2 = _cut(lines[idx + 1], 25);
      var rows = _rowsWith(h1.split(' ').take(3).join(' '));
      _note('R: rows h1=${rows.map((r) => '${r.$1} "${_cut(r.$2, 40)}"').toList()}');
      if (rows.isEmpty) {
        for (final e in find.byType(SmartTextWidget).evaluate()) {
          _note('R: SmartText ${_rectOf(e)} "${_cut((e.widget as SmartTextWidget).text, 40)}"');
        }
      } else {
        final c = rows.first.$1.center;
        await _rightClick(tester, c, 'R rc0');
        final links = find.text('קישורים');
        _note('R: קישורים items=${links.evaluate().length}');
        await tester.tap(links.first, warnIfMissed: false);
        await _pumpFor(tester, const Duration(seconds: 2));
        final sub = <String>[];
        for (final e in find.byType(MenuItemButton).evaluate()) {
          final t = find.descendant(of: find.byElementPredicate((x) => x == e), matching: find.byType(Text)).evaluate();
          sub.add('${t.isEmpty ? '-' : (t.first.widget as Text).data}@${_rectOf(e)}');
        }
        _note('R: MenuItemButtons=$sub');
        await _shot(tester, 'R_links_submenu');
        // פריט מתת-התפריט: הראשון שאינו בתפריט הראשי
        final mainLabels = {'העתקה', 'הערה', 'קישורים', 'חיפוש', 'מפרשים על פסקה זו', 'העתק את כל הפסקה', 'הוסף סימניה לקטע זה', 'דווח על טעות בספר'};
        Element? pick;
        for (final e in find.byType(MenuItemButton).evaluate()) {
          final t = find.descendant(of: find.byElementPredicate((x) => x == e), matching: find.byType(Text)).evaluate();
          final label = t.isEmpty ? '' : ((t.first.widget as Text).data ?? '');
          final r = _rectOf(e);
          if (label.isEmpty || mainLabels.contains(label) || label.startsWith('העתק') || label.startsWith('מפרשים') || label.startsWith('מעבר') || label.startsWith('פתח')) continue;
          if (r == null) continue;
          pick = e;
          _note('R: picking submenu item "$label" at $r');
          break;
        }
        if (pick != null) {
          await tester.tapAt(_rectOf(pick)!.center);
          await _pumpFor(tester, const Duration(seconds: 5));
          _note('R: tabs=${[for (final t in tabs.state.tabs) '${t.runtimeType}:${t.title}']} current=${tabs.state.currentTabIndex}');
          // חזרה לכרטיסיית הרמב"ם בלחיצה על הכותרת שלה
          final tabTitle = find.byWidgetPredicate((w) => w is Text && (w.data ?? '').contains('מגילה וחנוכה'));
          _note('R: tab title texts=${tabTitle.evaluate().map((e) => '${(e.widget as Text).data}@${_rectOf(e)}').toList()}');
          final tabRect = tabTitle.evaluate().map(_rectOf).whereType<Rect>().where((r) => r.top < 45).toList();
          if (tabRect.isNotEmpty && false) {
            _note('R: tapping tab header at ${tabRect.first}');
            await _leftClick(tester, tabRect.first.center);
          } else {
            final i = tabs.state.tabs.indexWhere((t) => t.title.contains('מגילה'));
            tabs.add(SetCurrentTab(i));
          }
          await _pumpFor(tester, const Duration(seconds: 4));
          _hl(ctx, 'R back');
          rows = _rowsWith(h1.split(' ').take(3).join(' '));
          _note('R: rows h1 back=${rows.map((r) => '${r.$1} "${_cut(r.$2, 40)}"').toList()}');
          if (rows.isNotEmpty) {
            await _rightClick(tester, rows.first.$1.center, 'R rc1 (halacha 1)');
            await _shot(tester, 'R_rc1');
            await tester.sendKeyEvent(LogicalKeyboardKey.escape);
            await _pumpFor(tester, const Duration(seconds: 1));
            final rows2 = _rowsWith(h2.split(' ').take(3).join(' '));
            if (rows2.isNotEmpty) {
              await _rightClick(tester, rows2.first.$1.center, 'R rc2 (halacha 2)');
              await tester.sendKeyEvent(LogicalKeyboardKey.escape);
              await _pumpFor(tester, const Duration(seconds: 1));
            }
          }
        }
      }
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
