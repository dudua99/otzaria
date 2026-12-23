// Local-only helper for the #7421 screenshots (never committed).
// Hover over very long sections in the commentators tab's section tree.
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/commentators_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentators_tab_screen.dart';
import 'package:otzaria/text_book/utils/link_processing.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tour/models/live_tip.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _only1024 = bool.fromEnvironment('ONLY1024');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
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

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

String _r(Rect r) =>
    '(${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()}; bottom=${r.bottom.round()})';

Rect? _rectOf(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
  return ro.localToGlobal(Offset.zero) & ro.size;
}

/// Paragraphs shown in overlay popups positioned by a CustomSingleChildLayout (tooltips, menus).
List<String> _overlayPopups() {
  final out = <String>[];
  for (final e in find.byType(RichText).evaluate()) {
    var inPopup = false;
    e.visitAncestorElements((a) {
      if (a.widget is CustomSingleChildLayout) {
        inPopup = true;
        return false;
      }
      return a.widget is! Overlay;
    });
    if (!inPopup) continue;
    final t = (e.widget as RichText).text.toPlainText();
    final r = _rectOf(e);
    out.add('"${t.length > 25 ? t.substring(0, 25) : t}"(${t.length}) ${r == null ? '' : _r(r)}');
  }
  return out;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 500));
  _note('$name: overlay popups=${_overlayPopups()}');
  final texts = _texts();
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'progress=${find.byType(ProgressIndicator).evaluate().length} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

/// The rendered tooltip box (RichText with the message, and its decorated box).
void _logTooltip(WidgetTester tester, String name, String message, Rect row, Offset mouse) {
  final view = tester.view;
  final screen = Size(view.physicalSize.width / view.devicePixelRatio,
      view.physicalSize.height / view.devicePixelRatio);
  Element? para;
  for (final e in find.byType(RichText).evaluate()) {
    final w = e.widget as RichText;
    if (w.text.toPlainText() == message) para = e;
  }
  if (para == null) {
    _note('$name: TOOLTIP NOT SHOWN');
    return;
  }
  final textRect = _rectOf(para)!;
  Rect? box;
  para.visitAncestorElements((a) {
    if (a.widget is DecoratedBox || a.widget is Container) {
      final r = _rectOf(a);
      if (r != null && r.width >= textRect.width && r.height >= textRect.height) {
        box = r;
        return false;
      }
    }
    return true;
  });
  final b = box ?? textRect;
  final rp = para.renderObject as RenderParagraph;
  final tp = TextPainter(text: rp.text, textDirection: rp.textDirection, textScaler: rp.textScaler)
    ..layout(maxWidth: textRect.width + 0.5);
  final lines = tp.computeLineMetrics().length;
  tp.dispose();
  final screenRect = Offset.zero & screen;
  final visible = b.intersect(screenRect);
  final visH = visible.height < 0 ? 0 : visible.height;
  _note('$name: screen=${screen.width.round()}x${screen.height.round()} row=${_r(row)} mouse=(${mouse.dx.round()},${mouse.dy.round()})');
  _note('$name: tooltip box=${_r(b)} text=${_r(textRect)} lines=$lines chars=${message.length}');
  _note('$name: leaves screen: top<0=${b.top < 0} bottom>${screen.height.round()}=${b.bottom > screen.height} '
      'left<0=${b.left < 0} right>${screen.width.round()}=${b.right > screen.width}; '
      'hidden px=${(b.height - visH).round()}');
  _note('$name: covers row=${b.overlaps(row)} covers mouse=${b.contains(mouse)}; '
      'share of screen height=${(visH / screen.height * 100).toStringAsFixed(1)}% '
      'area=${(b.width * b.height / (screen.width * screen.height) * 100).toStringAsFixed(1)}%');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('long section hover (#7421)', timeout: Timeout.none, (tester) async {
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
    await Settings.setValue<bool>(SettingsRepository.keyDarkMode, false);
    await Settings.setValue<bool>(SettingsRepository.keyFollowSystemTheme, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1280, 800));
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
    final appCtx = tester.element(find.byType(App));
    // Harness only: the "הידעת?" live tips would pop up over the tree.
    try {
      tester.element(find.text('ספרייה').first).read<TourCubit>().dismissAllLiveTips();
      _note('live tips dismissed via TourCubit');
    } catch (e) {
      await Settings.setValue<String>(LiveTipStorage.resolvedTipsKey,
          LiveTipStorage.encode(LiveTipId.values.toSet(), allDisabled: true));
      _note('live tips disabled via setting ($e)');
    }
    _note('brightness=${Theme.of(appCtx).brightness}');
    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    final library = await DataRepository.instance.library;
    final tur = library.getAllBooks().whereType<TextBook>().where((b) => b.title == 'טור').toList();
    _note('books titled "טור": ${tur.length}');

    // Load once to pick the sections from the real content.
    final probe = TextBookTab(book: tur.first, index: 0);
    appCtx.read<TabsBloc>().add(AddTab(probe));
    appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => probe.bloc.state is TextBookLoaded);
    final loaded = probe.bloc.state as TextBookLoaded;
    final windowed = loaded.content;
    final content = await splitContentLines(await DataRepository.instance
        .getBookText(tur.first.title, categoryId: tur.first.categoryId, fileType: tur.first.fileType));
    _note('full content lines=${content.length} windowed non-empty=${windowed.where((l) => l.isNotEmpty).length}');
    final chapters = loaded.tableOfContents.expand((e) => e.children).toList();
    final oc = chapters.first;
    final ocEnd = chapterEndLineIndex(chapters, oc, content.length);
    _note('chapter end line=$ocEnd');
    _note('chapter "${oc.text}" children=${oc.children.length} lines=${content.length}');
    final lens = <int, String>{};
    for (var i = 0; i < oc.children.length; i++) {
      final end = i + 1 < oc.children.length ? oc.children[i + 1].index - 1 : ocEnd;
      lens[i] = sectionFullText(content, oc.children[i].index, end);
    }
    // (1) the longest section of אורח חיים (cut); (2) the longest that is not cut.
    final cutIdx = lens.keys.reduce((a, b) {
      int raw(int i) {
        final end = i + 1 < oc.children.length ? oc.children[i + 1].index - 1 : ocEnd;
        var n = 0;
        for (var l = oc.children[i].index; l <= end; l++) {
          n += content[l].length;
        }
        return n;
      }
      return raw(a) >= raw(b) ? a : b;
    });
    final notCut = lens.entries.where((e) => !e.value.endsWith('…')).toList()
      ..sort((a, b) => b.value.length.compareTo(a.value.length));
    final fullIdx = notCut.first.key;
    final cutCount = lens.values.where((v) => v.endsWith('…')).length;
    _note('sections cut=$cutCount of ${lens.length}; longest raw = "${oc.children[cutIdx].text}" '
        'tooltip chars=${lens[cutIdx]!.length}; longest not cut = "${oc.children[fullIdx].text}" chars=${lens[fullIdx]!.length}');
    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));

    Future<void> openAt(int childIdx) async {
      appCtx.read<TabsBloc>().add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final tab = TextBookTab(book: tur.first, index: oc.children[childIdx].index + 1);
      appCtx.read<TabsBloc>().add(AddTab(tab));
      appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 3));
      final ctab = CommentatorsTab(sourceTab: tab);
      appCtx.read<TabsBloc>().add(AddTab(ctab, insertAdjacent: true));
      await _waitUntil(tester, () => ctab.bloc.state is TextBookLoaded);
      await _pumpFor(tester, const Duration(seconds: 4));
      final toggle = find.descendant(
        of: find.byType(CommentatorsTabScreen),
        matching: find.byType(NavPanelToggleButton),
      );
      if (toggle.evaluate().isNotEmpty) {
        await tester.tap(toggle.first, warnIfMissed: false);
        await _pumpFor(tester, const Duration(seconds: 3));
      }
      _note('tabs=${appCtx.read<TabsBloc>().state.tabs.map((t) => t.title).toList()}');
    }

    Future<void> hover(String name, int childIdx, {double alignment = 0.5}) async {
      final title = oc.children[childIdx].text;
      Finder rowFinder() => find.ancestor(
        of: find.descendant(of: find.byType(CommentatorsTabScreen), matching: find.text(title)),
        matching: find.byType(Tooltip),
      );
      final f = rowFinder();
      // The tree list is lazy: scroll it until the row is built.
      final first = find.descendant(
        of: find.byType(CommentatorsTabScreen),
        matching: find.text('סימן א'),
      );
      if (first.evaluate().isNotEmpty) {
        final scrollable = Scrollable.of(first.evaluate().first);
        final pos = scrollable.position;
        for (var i = 0; i < 400 && f.evaluate().isEmpty; i++) {
          if (pos.pixels >= pos.maxScrollExtent) break;
          pos.jumpTo((pos.pixels + 250).clamp(0, pos.maxScrollExtent));
          await tester.pump(const Duration(milliseconds: 50));
          await tester.pump(const Duration(milliseconds: 50));
        }
        _note('$name: tree scrolled to ${pos.pixels.round()} of ${pos.maxScrollExtent.round()}');
      }
      _note('$name: section "${oc.children[childIdx].text}" rows with this tooltip=${f.evaluate().length}');
      if (f.evaluate().isEmpty) {
        final tips = find.descendant(of: find.byType(CommentatorsTabScreen), matching: find.byType(Tooltip));
        _note('$name: tooltips in screen=${tips.evaluate().length}: ' +
            tips.evaluate().take(30).map((e) {
              final m = (e.widget as Tooltip).message ?? '';
              return '[${m.length}] ${m.substring(0, m.length < 30 ? m.length : 30)}';
            }).join(' | '));
        final ts = _texts().where((t) => t.length > 3).take(60).toList();
        _note('$name: texts=$ts');
        return;
      }
      {
        // Put the row in the middle (0.5) or at the bottom edge (1.0) of the tree viewport.
        final el = f.evaluate().first;
        final scrollable = Scrollable.of(el);
        final vp = _rectOf(scrollable.context as Element)!;
        final r0 = _rectOf(el)!;
        final want = vp.top + (vp.height - r0.height) * alignment;
        final pos = scrollable.position;
        pos.jumpTo((pos.pixels + (r0.top - want)).clamp(0, pos.maxScrollExtent));
        await _pumpFor(tester, const Duration(seconds: 1));
        _note('$name: tree viewport=${_r(vp)} row before=${_r(r0)} want top=${want.round()} found after=${f.evaluate().length}');
      }
      final row = _rectOf(f.evaluate().first)!;
      final message = (tester.widget<Tooltip>(f.first)).message ?? '';
      _note('$name: tooltip message chars=${message.length} same as full-content section text=${message == lens[childIdx]} '
          'ends with …=${message.endsWith('…')}');
      final rowText = find.descendant(of: f.first, matching: find.byType(Text));
      _note('$name: row text="${(tester.widget<Text>(rowText.first)).data}"');
      final mouse = row.center;
      final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await g.addPointer(location: mouse + const Offset(0, -200));
      await tester.pump(const Duration(milliseconds: 50));
      await g.moveTo(mouse);
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      bool shown() => find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText() == message).evaluate().isNotEmpty;
      for (var attempt = 1; attempt <= 4 && !shown(); attempt++) {
        final hit = HitTestResult();
        WidgetsBinding.instance.hitTestInView(hit, mouse, tester.view.viewId);
        final path = hit.path.map((e) => e.target.runtimeType.toString()).take(12).join('>');
        _note('$name: not shown yet, attempt $attempt; hit path at mouse: $path');
        final top = hit.path.first.target;
        if (top is RenderParagraph) {
          final t = top.text.toPlainText();
          final r = top.localToGlobal(Offset.zero) & top.size;
          _note('$name: top paragraph at mouse: "${t.length > 120 ? t.substring(0, 120) : t}" (${t.length} chars) rect=${_r(r)}');
        }
        await g.moveTo(mouse + const Offset(0, 60));
        await _pumpFor(tester, const Duration(milliseconds: 600));
        await g.moveTo(mouse);
        await _pumpFor(tester, const Duration(milliseconds: 2000));
      }
      _logTooltip(tester, name, message, row, mouse);
      await _shot(tester, name);
      await g.moveTo(Offset(row.center.dx, 150));
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      await g.removePointer();
      await _pumpFor(tester, const Duration(milliseconds: 500));
      _note('$name: after leaving, overlay popups=${_overlayPopups()}');
    }

    for (final size in [if (!_only1024) const Size(1280, 800), const Size(1024, 700)]) {
      final s = '${size.width.round()}x${size.height.round()}';
      await windowManager.setSize(size);
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 2));
      await openAt(cutIdx);
      await hover('${s}_1_cut', cutIdx);
      await openAt(fullIdx);
      await hover('${s}_2_longest_not_cut', fullIdx);
      await openAt(cutIdx);
      await hover('${s}_3_cut_row_at_bottom', cutIdx, alignment: 1.0);
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
