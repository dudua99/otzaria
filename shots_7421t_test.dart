// Local-only helper for the #7421 (7421t) screenshots (never committed).
// Hover over long sections in the commentators tab's section tree, BEFORE and
// AFTER the 16-line limit. Works on both builds: the row is found by its
// RawTooltip (the Material Tooltip wraps one too) and its semanticsTooltip.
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
import 'package:otzaria/widgets/lists/nav_tree_tile.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/tour/models/live_tip.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');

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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 500));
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

/// The rendered tooltip box: the paragraph with the message and its decorated box.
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
    if (a.widget is DecoratedBox) {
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
  final tp = TextPainter(
    text: rp.text,
    textDirection: rp.textDirection,
    textScaler: rp.textScaler,
    maxLines: rp.maxLines,
    ellipsis: rp.overflow == TextOverflow.ellipsis ? '…' : null,
  )..layout(maxWidth: textRect.width + 0.5);
  final lines = tp.computeLineMetrics().length;
  tp.dispose();
  final screenRect = Offset.zero & screen;
  final visible = b.intersect(screenRect);
  final visH = visible.height < 0 ? 0 : visible.height;
  _note('$name: screen=${screen.width.round()}x${screen.height.round()} row=${_r(row)} mouse=(${mouse.dx.round()},${mouse.dy.round()})');
  _note('$name: tooltip box=${_r(b)} text=${_r(textRect)} shown lines=$lines maxLines=${rp.maxLines} '
      'cut with …=${rp.didExceedMaxLines} chars=${message.length} ends with …=${message.endsWith('…')}');
  _note('$name: leaves window: top<0=${b.top < 0} bottom>${screen.height.round()}=${b.bottom > screen.height} '
      'left<0=${b.left < 0} right>${screen.width.round()}=${b.right > screen.width}; '
      'hidden px=${(b.height - visH).round()}; ${b.bottom <= row.top ? 'above the row' : 'below the row'}');
  _note('$name: covers row=${b.overlaps(row)} covers mouse=${b.contains(mouse)}; '
      'height share of window=${(b.height / screen.height * 100).toStringAsFixed(1)}%');
}

class _Target {
  const _Target(this.label, this.bookTitle, {this.sectionTitle, this.chapterTitle});
  final String label;
  final String bookTitle;
  final String? sectionTitle;
  // Without sectionTitle: the section of this chapter with the longest hover text.
  final String? chapterTitle;
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('section hover limit (#7421 7421t)', timeout: Timeout.none, (tester) async {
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

    // Resolve each target: book, chapter, section index, full text the app builds.
    final targets = <_Target>[
      const _Target('tur_siman_shin_alef', 'טור', sectionTitle: 'סימן שא'),
      const _Target('rambam_4_2', 'משנה תורה, הלכות יסודי התורה', chapterTitle: 'פרק ד'),
      const _Target('longest_dor_hamelaktim_shach', 'דור המלקטים על אורח חיים',
          sectionTitle: 'סימן שח – מוקצה מחמת חסרון כיס'),
    ];
    final resolved = <String, (TextBook, int, String)>{};
    for (final t in targets) {
      final books = library.getAllBooks().whereType<TextBook>().where((b) => b.title == t.bookTitle).toList();
      if (books.isEmpty) {
        _note('${t.label}: BOOK NOT FOUND ${t.bookTitle}');
        continue;
      }
      final book = books.first;
      final probe = TextBookTab(book: book, index: 0);
      appCtx.read<TabsBloc>().add(AddTab(probe));
      appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
      await _waitUntil(tester, () => probe.bloc.state is TextBookLoaded);
      final loaded = probe.bloc.state as TextBookLoaded;
      final content = await splitContentLines(await DataRepository.instance
          .getBookText(book.title, categoryId: book.categoryId, fileType: book.fileType));
      final chapters = loaded.tableOfContents.expand((e) => e.children).toList();
      for (final ch in chapters) {
        if (resolved.containsKey(t.label)) break;
        if (t.chapterTitle != null && ch.text.trim() != t.chapterTitle) continue;
        var best = -1;
        var bestLen = -1;
        for (var i = 0; i < ch.children.length; i++) {
          final c = ch.children[i];
          final end = i + 1 < ch.children.length
              ? ch.children[i + 1].index - 1
              : chapterEndLineIndex(chapters, ch, content.length);
          if (t.sectionTitle != null) {
            if (c.text.trim() == t.sectionTitle) best = i;
            if (best >= 0) break;
            continue;
          }
          final len = sectionFullText(content, c.index, end, maxChars: 100000).length;
          if (len > bestLen) {
            bestLen = len;
            best = i;
          }
        }
        if (ch.children.isEmpty && t.chapterTitle != null) {
          // A chapter without sections: the tree lists its paragraphs (one line each).
          final last = chapterEndLineIndex(chapters, ch, content.length);
          var bl = -1;
          var bll = -1;
          for (var l = ch.index + 1; l <= last; l++) {
            final len = sectionFullText(content, l, l, maxChars: 100000).length;
            if (len > bll) {
              bll = len;
              bl = l;
            }
          }
          final full = sectionFullText(content, bl, bl);
          resolved[t.label] = (book, bl, full);
          _note('${t.label}: book "${book.title}" chapter "${ch.text}" lines ${ch.index}..$last, '
              'longest paragraph line $bl (${content[bl].length} raw chars) hover text chars=${full.length}');
          continue;
        }
        if (best < 0) continue;
        final i = best;
        final c = ch.children[i];
        final end = i + 1 < ch.children.length
            ? ch.children[i + 1].index - 1
            : chapterEndLineIndex(chapters, ch, content.length);
        var raw = 0;
        for (var l = c.index; l <= end && l < content.length; l++) {
          raw += content[l].length;
        }
        final full = sectionFullText(content, c.index, end);
        resolved[t.label] = (book, c.index, full);
        _note('${t.label}: book "${book.title}" lines=${content.length} chapter "${ch.text}" '
            '(${ch.children.length} sections) section #$i "${c.text}" lines ${c.index}..$end '
            '(${end - c.index + 1} source lines, $raw raw chars) hover text chars=${full.length}');
      }
      if (!resolved.containsKey(t.label)) _note('${t.label}: SECTION NOT FOUND');
      appCtx.read<TabsBloc>().add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    Future<void> openAt(TextBook book, int line) async {
      appCtx.read<TabsBloc>().add(CloseAllTabs());
      await _pumpFor(tester, const Duration(seconds: 1));
      final tab = TextBookTab(book: book, index: line + 1);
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

    Future<void> hover(String name, String label, {double alignment = 0.5}) async {
      final r = resolved[label];
      if (r == null) return;
      final (book, line, full) = r;
      await openAt(book, line);
      Finder rowFinder() => find.descendant(
        of: find.byType(CommentatorsTabScreen),
        matching: find.byWidgetPredicate((w) => w is RawTooltip && w.semanticsTooltip == full),
      );
      final f = rowFinder();
      final anyRow = find.descendant(of: find.byType(CommentatorsTabScreen), matching: find.byType(NavTreeTile));
      if (f.evaluate().isEmpty && anyRow.evaluate().isNotEmpty) {
        final pos = Scrollable.of(anyRow.evaluate().first).position;
        pos.jumpTo(0);
        await tester.pump(const Duration(milliseconds: 100));
        for (var i = 0; i < 2000 && f.evaluate().isEmpty; i++) {
          if (pos.pixels >= pos.maxScrollExtent) break;
          pos.jumpTo((pos.pixels + 250).clamp(0, pos.maxScrollExtent));
          await tester.pump(const Duration(milliseconds: 50));
          await tester.pump(const Duration(milliseconds: 50));
        }
        _note('$name: tree scrolled to ${pos.pixels.round()} of ${pos.maxScrollExtent.round()}');
      }
      _note('$name: rows with this hover text=${f.evaluate().length}');
      if (f.evaluate().isEmpty) {
        _note('$name: texts=${_texts().where((t) => t.length > 3).take(60).toList()}');
        return;
      }
      {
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
      final rowText = find.descendant(of: f.first, matching: find.byType(Text));
      _note('$name: row text="${(tester.widget<Text>(rowText.first)).data}"');
      final mouse = row.center;
      final g = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await g.addPointer(location: mouse + const Offset(0, -200));
      await tester.pump(const Duration(milliseconds: 50));
      await g.moveTo(mouse);
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      bool shown() => find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText() == full).evaluate().isNotEmpty;
      for (var attempt = 1; attempt <= 4 && !shown(); attempt++) {
        _note('$name: not shown yet, attempt $attempt');
        await g.moveTo(mouse + const Offset(0, 60));
        await _pumpFor(tester, const Duration(milliseconds: 600));
        await g.moveTo(mouse);
        await _pumpFor(tester, const Duration(milliseconds: 2000));
      }
      _logTooltip(tester, name, full, row, mouse);
      await _shot(tester, name);
      await g.moveTo(Offset(row.center.dx, 150));
      await _pumpFor(tester, const Duration(milliseconds: 1500));
      await g.removePointer();
      await _pumpFor(tester, const Duration(milliseconds: 500));
      _note('$name: after leaving, hover text still shown=${shown()}');
    }

    for (final size in [const Size(1280, 800), const Size(1024, 700)]) {
      final s = '${size.width.round()}x${size.height.round()}';
      await windowManager.setSize(size);
      await windowManager.setPosition(Offset.zero);
      await _pumpFor(tester, const Duration(seconds: 2));
      await hover('${s}_1_tur_shin_alef_middle', 'tur_siman_shin_alef');
      await hover('${s}_2_tur_shin_alef_bottom', 'tur_siman_shin_alef', alignment: 1.0);
      await hover('${s}_3_rambam_4_2_middle', 'rambam_4_2');
      await hover('${s}_4_longest_section_middle', 'longest_dor_hamelaktim_shach');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
