// Local-only harness for #7965 3rd attempt (never committed).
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
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/main.dart' as app;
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
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';
import 'package:otzaria/widgets/smart_text/smart_text_widget.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _scen = String.fromEnvironment('SCEN', defaultValue: 'CS');
const _w = 1536.0;
const _h = 864.0;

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

Future<bool> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(minutes: 3)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 100));
  }
  return true;
}

Rect? _rectOf(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
  return ro.localToGlobal(Offset.zero) & ro.size;
}

String _cut(String s, [int n = 40]) {
  final t = s.replaceAll(RegExp('<[^>]*>'), '').replaceAll('\n', ' ').trim();
  return t.length > n ? t.substring(0, n) : t;
}

TextBookTab? _currentTab(BuildContext ctx) {
  final t = ctx.read<TabsBloc>().state.currentTab;
  return t is TextBookTab ? t : null;
}

Future<void> _shot(WidgetTester tester, String n) async {
  final size = await windowManager.getSize();
  _note('ready $n window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$n.txt').writeAsStringSync(n);
  final done = File('$_dir/done_$n.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 60));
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
    _note('$tag: no loaded tab (${ctx.read<TabsBloc>().state.currentTab.runtimeType})');
    return;
  }
  _note('$tag: book="${tab!.book.title}" selectedIndex=${st.selectedIndex} highlightedLine=${st.highlightedLine} '
      'highlightText="${_cut(st.highlightText, 30)}" range=${st.highlightRange} pinpoint=${st.pinpointHighlightIndex} '
      'searchText="${st.searchText}" visible=${st.visibleIndices.take(6).toList()} sel="${_cut(st.selectedTextForNote ?? '', 30)}"');
}

List<(Rect, String)> _rowsWith(String needle) {
  final out = <(Rect, String)>[];
  for (final e in find.byType(SmartTextWidget).evaluate()) {
    final r = _rectOf(e);
    final t = (e.widget as SmartTextWidget).text;
    if (r != null && r.top > 90 && r.top < _h - 20 && t.contains(needle)) out.add((r, t));
  }
  return out;
}

void _overlayInfo(String tag) {
  final items = <String>[];
  for (final e in find.byType(MenuItemButton).evaluate()) {
    final t = find.descendant(of: find.byElementPredicate((x) => x == e), matching: find.byType(Text)).evaluate();
    items.add('${t.isEmpty ? '-' : (t.first.widget as Text).data}@${_rectOf(e)?.topLeft}');
  }
  final vis = <String>[];
  for (final e in find.byType(Visibility).evaluate()) {
    final v = e.widget as Visibility;
    if (v.maintainState && !v.maintainSize) vis.add('visible=${v.visible}');
  }
  final overlays = find.byType(Overlay).evaluate().length;
  _semDump(tag);
  _note('$tag: MenuItemButtons(${items.length})=${items.take(16).toList()} menuVisibilityWidgets=$vis overlays=$overlays');
}

void _semDump(String tag) {
  final owner = RendererBinding.instance.renderViews.first.owner?.semanticsOwner;
  final root = owner?.rootSemanticsNode;
  if (root == null) { _note('$tag: SEM no semantics root'); return; }
  final menu = <String>[];
  var total = 0;
  final keys = ['העתק', 'חיפוש', 'הוסף סימניה', 'דווח על טעות', 'קישורים', 'מפרשים'];
  void visit(SemanticsNode n) {
    total++;
    final d = n.getSemanticsData();
    final l = d.label;
    if (keys.any(l.startsWith)) menu.add('"${l.length > 20 ? l.substring(0, 20) : l}" hidden=${d.flagsCollection.isHidden} rect=${n.rect.size}');
    n.visitChildren((c) { visit(c); return true; });
  }
  visit(root);
  _note('$tag: SEM nodes=$total menu-label nodes(${menu.length})=$menu');
}

String? _wid;
Future<String?> _windowId() async {
  if (_wid != null) return _wid;
  final r = await Process.run('bash', ['-c', 'xdotool search --onlyvisible --classname otzaria | tail -1']);
  _wid = (r.stdout as String).trim();
  final g = await Process.run('bash', ['-c', 'xdotool getwindowgeometry $_wid']);
  _note('xdotool window=$_wid geom=${(g.stdout as String).replaceAll('\n', ' ')}');
  return _wid;
}

Future<void> _xdo(WidgetTester tester, String args) async {
  final wid = await _windowId();
  final fut = Process.run('bash', ['-c', 'xdotool $args'.replaceAll('{W}', wid ?? '')]);
  var done = false;
  fut.then((_) => done = true);
  while (!done) {
    await tester.pump(const Duration(milliseconds: 30));
  }
  final r = await fut;
  if (r.exitCode != 0) _note('xdotool $args rc=${r.exitCode} ${r.stderr}');
}

/// Real X11 right-click (through GTK → engine → binding).
Future<void> _xRightClick(WidgetTester tester, Offset p, String tag) async {
  _note('$tag: XDOTOOL right-click at $p');
  await _xdo(tester, 'mousemove --window {W} ${(p.dx - 30).round()} ${(p.dy - 8).round()}');
  await _pumpFor(tester, const Duration(milliseconds: 300));
  await _xdo(tester, 'mousemove --window {W} ${p.dx.round()} ${p.dy.round()}');
  await _pumpFor(tester, const Duration(milliseconds: 600));
  await _xdo(tester, 'click 3');
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _overlayInfo(tag);
}

Future<void> _synRightClick(WidgetTester tester, Offset p, String tag) async {
  _note('$tag: SYNTHETIC mouse right-click at $p');
  final g = await tester.createGesture(kind: PointerDeviceKind.mouse, buttons: kSecondaryMouseButton);
  await g.addPointer(location: p);
  await tester.pump(const Duration(milliseconds: 100));
  await g.down(p);
  await tester.pump(const Duration(milliseconds: 80));
  await g.up();
  await g.removePointer();
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  _overlayInfo(tag);
}

Future<void> _xEsc(WidgetTester tester) async {
  await _xdo(tester, 'windowfocus --sync {W} key Escape');
  await _pumpFor(tester, const Duration(milliseconds: 800));
}

Future<void> _openNav(WidgetTester tester, String label) async {
  final navItem = find.ancestor(of: find.text(label).first, matching: find.byType(NavRailItem));
  final navBtn = find.descendant(of: navItem, matching: find.byType(IconButton));
  final r = _rectOf(navBtn.evaluate().first)!;
  await _xdo(tester, 'mousemove --window {W} ${r.center.dx.round()} ${r.center.dy.round()} click 1');
  await _pumpFor(tester, const Duration(seconds: 2));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  binding.shouldPropagateDevicePointerEvents = true;

  testWidgets('#7965b repro', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack.toString().split('\n').take(25).join('\n')}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    final semHandle = tester.ensureSemantics();
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('scen=$_scen lib=$libPath dpr=${tester.view.devicePixelRatio}');
    if (libPath != '${Platform.environment['HOME']}/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(_w, _h));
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
    _note('view size=${tester.view.physicalSize} window=${await windowManager.getSize()}');
    await _windowId();

    if (_scen.contains('C')) {
      // ---- C04: find-ref → Rambam ד,א → right-click → קישורים → שבת כא: → back → right-click ×4
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      await _openNav(tester, 'איתור');
      final up = await _waitUntil(tester, () => find.byType(FindRefDialog).evaluate().isNotEmpty, timeout: const Duration(seconds: 20));
      _note('C04: find-ref dialog open=$up');
      final f = find.descendant(of: find.byType(FindRefDialog), matching: find.byType(EditableText));
      await tester.enterText(f.first, 'רמב"ם הלכות חנוכה פרק ד הלכה א');
      await _pumpFor(tester, const Duration(seconds: 6));
      final resTexts = <String>[
        for (final e in find.descendant(of: find.byType(FindRefDialog), matching: find.byType(Text)).evaluate())
          if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
      ];
      _note('C04: dialog texts=${resTexts.take(20).toList()}');
      await _xdo(tester, 'windowfocus --sync {W} key Return');
      await _pumpFor(tester, const Duration(seconds: 3));
      if (find.byType(FindRefDialog).evaluate().isNotEmpty) {
        final first = find.descendant(of: find.byType(FindRefDialog), matching: find.byWidgetPredicate((w) => (w is Text && (w.data ?? '').contains('הלכות מגילה וחנוכה')) || (w is RichText && w.text.toPlainText().contains('הלכות מגילה וחנוכה'))));
        _note('C04: Return did not open; clicking first result (${first.evaluate().length})');
        if (first.evaluate().isNotEmpty) {
          final r = _rectOf(first.evaluate().first)!;
          await _xdo(tester, 'mousemove --window {W} ${r.center.dx.round()} ${r.center.dy.round()} click 1');
        }
      } else {
        _note('C04: opened by Return');
      }
      await _waitBookLoaded(tester, ctx, 'מגילה');
      if (_currentTab(ctx) == null) { _note('C04 ABORT not opened'); File('$_dir/finished.txt').writeAsStringSync('ok'); return; }
      await _pumpFor(tester, const Duration(seconds: 5));
      _hl(ctx, 'C04 opened');
      final st = _currentTab(ctx)!.bloc.state as TextBookLoaded;
      final sel = st.selectedIndex;
      String h1 = '', h2 = '';
      if (sel != null) {
        h1 = _cut(st.content[sel], 18);
        h2 = _cut(st.content[sel + 1], 18);
      }
      _note('C04: selected line [$sel]="$h1" next="$h2"');
      var rows = _rowsWith(h1);
      _note('C04: rows h1=${rows.map((r) => '${r.$1}').toList()}');
      if (rows.isEmpty) {
        _note('C04: ABORT no rows');
      } else {
        final c = rows.first.$1.center;
        await _shot(tester, 'C04_opened');
        await _xRightClick(tester, c, 'C04 rc0 (first, on selected)');
        await _shot(tester, 'C04_rc0');
        final links = find.text('קישורים');
        _note('C04: קישורים=${links.evaluate().length}');
        if (links.evaluate().isNotEmpty) {
          final lr = _rectOf(links.evaluate().first)!;
          await _xdo(tester, 'mousemove --window {W} ${lr.center.dx.round()} ${lr.center.dy.round()}');
          await _pumpFor(tester, const Duration(milliseconds: 1200));
          if (find.textContaining('שבת').evaluate().where((e) => e.widget is Text).isEmpty) {
            await _xdo(tester, 'click 1');
            await _pumpFor(tester, const Duration(milliseconds: 1500));
          }
          _overlayInfo('C04 links submenu');
          final shab = find.byWidgetPredicate((w) => w is Text && (w.data ?? '').contains('שבת') && (w.data ?? '').contains('כא'));
          _note('C04: shabbat items=${shab.evaluate().map((e) => '${(e.widget as Text).data}@${_rectOf(e)}').toList()}');
          await _shot(tester, 'C04_links');
          if (shab.evaluate().isNotEmpty) {
            final sr = _rectOf(shab.evaluate().first)!;
            await _xdo(tester, 'mousemove --window {W} ${sr.center.dx.round()} ${sr.center.dy.round()}');
            await _pumpFor(tester, const Duration(milliseconds: 400));
            await _xdo(tester, 'click 1');
            await _pumpFor(tester, const Duration(seconds: 5));
            _note('C04: tabs=${[for (final t in tabs.state.tabs) '${t.runtimeType}:${t.title}']} current=${tabs.state.currentTabIndex}');
            // back to the Rambam tab by clicking its header
            final tabTitle = find.byWidgetPredicate((w) => w is Text && (w.data ?? '').contains('מגילה וחנוכה'));
            final hdr = tabTitle.evaluate().map(_rectOf).whereType<Rect>().where((r) => r.top < 80).toList();
            _note('C04: tab headers=$hdr');
            if (hdr.isNotEmpty) {
              final hr = HitTestResult();
              WidgetsBinding.instance.hitTestInView(hr, hdr.first.center, tester.view.viewId);
              _note('C04: header hit path=${hr.path.take(30).map((h) => h.target.runtimeType.toString()).toList()}');
              for (final e in find.byType(Tooltip).evaluate()) {
                final r = _rectOf(e);
                if (r != null && r.contains(hdr.first.center)) _note('C04: tooltip at header: "${(e.widget as Tooltip).message}" $r');
              }
            }
            if (hdr.isNotEmpty) {
              await _xdo(tester, 'mousemove --window {W} ${(hdr.first.right - 15).round()} ${hdr.first.center.dy.round()} click 1');
            } else {
              tabs.add(SetCurrentTab(tabs.state.tabs.indexWhere((t) => t.title.contains('מגילה'))));
            }
            await _pumpFor(tester, const Duration(seconds: 4));
            if (_currentTab(ctx)?.book.title.contains('מגילה') != true) {
              _note('C04: header click did not switch (current=${tabs.state.currentTabIndex} tabs=${[for (final t in tabs.state.tabs) '${t.runtimeType}:${t.title}']} screen=${ctx.read<NavigationBloc>().state.currentScreen}); clicking again with focus');
              await _xdo(tester, 'windowfocus --sync {W} mousemove --window {W} ${(hdr.first.right - 15).round()} ${hdr.first.center.dy.round()} click 1');
              await _pumpFor(tester, const Duration(seconds: 3));
            }
            if (_currentTab(ctx)?.book.title.contains('מגילה') != true) {
              _note('C04: still not switched; SetCurrentTab');
              tabs.add(SetCurrentTab(tabs.state.tabs.indexWhere((t) => t.title.contains('מגילה'))));
              await _pumpFor(tester, const Duration(seconds: 4));
            }
            _hl(ctx, 'C04 back');
            rows = _rowsWith(h1);
            _note('C04: rows h1 back=${rows.map((r) => '${r.$1}').toList()}');
            if (rows.isNotEmpty) {
              final c1 = rows.first.$1.center;
              for (var i = 1; i <= 4; i++) {
                await _xRightClick(tester, c1, 'C04 back rc$i (halacha 1)');
                if (i == 1) await _shot(tester, 'C04_back_rc1');
                _hl(ctx, 'C04 back rc$i');
                await _xEsc(tester);
              }
              await _synRightClick(tester, c1, 'C04 back syn (halacha 1)');
              await _xEsc(tester);
              final rows2 = _rowsWith(h2);
              if (rows2.isNotEmpty) {
                await _xRightClick(tester, rows2.first.$1.center, 'C04 back rc (halacha 2)');
                await _shot(tester, 'C04_back_h2');
                await _xEsc(tester);
              }
            }
          }
        }
      }
    }

    if (_scen.contains('S')) {
      // ---- C07: search → double-click Rashi result → right-click on the selected phrase
      tabs.add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
      ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.library));
      await _pumpFor(tester, const Duration(seconds: 2));
      await _openNav(tester, 'חיפוש');
      final up = await _waitUntil(tester, () => find.byType(SearchDialog).evaluate().isNotEmpty, timeout: const Duration(seconds: 20));
      _note('C07: search dialog open=$up');
      final qField = find.descendant(of: find.byType(SearchDialog), matching: find.byType(EditableText));
      await tester.enterText(qField.first, 'למה פרשה זו סתומה');
      await _pumpFor(tester, const Duration(seconds: 1));
      await tester.tap(find.byKey(const ValueKey('search-dialog-submit')).first);
      await _pumpFor(tester, const Duration(seconds: 12));
      await _waitUntil(tester, () => find.byWidgetPredicate((w) => (w is Text && (w.data ?? '').contains('רש"י')) || (w is RichText && w.text.toPlainText().contains('רש"י'))).evaluate().isNotEmpty, timeout: const Duration(seconds: 40));
      _note('C07: tabs=${[for (final t in tabs.state.tabs) '${t.runtimeType}:${t.title}']} screen texts=${find.byType(Text).evaluate().map((e) => (e.widget as Text).data ?? '').where((t) => t.isNotEmpty).take(40).toList()}');
      final re = RegExp('רש[״"]י על בראשית');
      final cards = find.byWidgetPredicate((w) => (w is Text && re.hasMatch(w.data ?? '')) || (w is RichText && re.hasMatch(w.text.toPlainText())));
      final res1 = find.text('מדרש שכל טוב');
      if (res1.evaluate().isNotEmpty) {
        final rr = _rectOf(res1.evaluate().first)!;
        await _xdo(tester, 'mousemove --window {W} ${rr.center.dx.round()} ${(rr.center.dy + 60).round()}');
        for (var i = 0; i < 40 && cards.evaluate().where((e) => (_rectOf(e)?.top ?? 0) > 120 && (_rectOf(e)?.bottom ?? 9999) < _h - 30).isEmpty; i++) {
          await _xdo(tester, 'click 5');
          await _pumpFor(tester, const Duration(milliseconds: 250));
        }
      }
      _note('C07: texts with רש"י=${find.byWidgetPredicate((w) => (w is Text && (w.data ?? '').contains('רש"י')) || (w is RichText && w.text.toPlainText().contains('רש"י'))).evaluate().map((e) => '${e.widget is Text ? (e.widget as Text).data : _cut((e.widget as RichText).text.toPlainText(), 40)}@${_rectOf(e)}').take(12).toList()}');
      final cardRects = cards.evaluate().map(_rectOf).whereType<Rect>().where((r) => r.top > 120 && r.bottom < _h - 30).toList();
      _note('C07: cards texts=${cards.evaluate().map((e) => '${e.widget is Text ? (e.widget as Text).data : _cut((e.widget as RichText).text.toPlainText(), 50)}@${_rectOf(e)}').toList()}');
      _note('C07: rashi cards=$cardRects');
      if (cardRects.isNotEmpty) {
        final p = cardRects.first.center;
        await _xdo(tester, 'mousemove --window {W} ${p.dx.round()} ${p.dy.round()}');
        await _pumpFor(tester, const Duration(milliseconds: 400));
        await _xdo(tester, 'click --repeat 2 --delay 90 1');
        await _waitBookLoaded(tester, ctx, 'רש"י');
        await _pumpFor(tester, const Duration(seconds: 5));
        _hl(ctx, 'C07 opened');
        final st = _currentTab(ctx)!.bloc.state as TextBookLoaded;
        final sel = st.selectedIndex ?? st.highlightedLine;
        _note('C07: selected/highlighted=$sel "${sel == null ? '' : _cut(st.content[sel], 50)}"');
        var rows = _rowsWith('ויחי יעקב');
        _note('C07: rows=${rows.map((r) => '${r.$1} "${_cut(r.$2, 30)}"').toList()}');
        if (rows.isNotEmpty) {
          final c = rows.first.$1.center;
          await _shot(tester, 'C07_opened');
          for (var i = 1; i <= 3; i++) {
            await _xRightClick(tester, c, 'C07 rc$i');
            if (i == 1) await _shot(tester, 'C07_rc1');
            _hl(ctx, 'C07 rc$i');
            await _xEsc(tester);
          }
          await _synRightClick(tester, c, 'C07 syn');
          await _xEsc(tester);
        }
      }
    }
    semHandle.dispose();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
