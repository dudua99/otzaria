DONE

# seg8506 real-app shots
- env: Ubuntu 24.04.5 LTS native, x86_64, nproc 4; Flutter 3.50.1; Rust stable (rustup); WPE SDK 2.48.7 + lunar libicu72/libavif15/libdav1d6 + libjpeg.so.62 (libjpeg-turbo 2.1.5) per SHOTS.md; Xvfb :99 1920x1080, openbox, LANG=he_IL.UTF-8, Noto Sans Hebrew
- library: SeforimLibrary v44-20261218123905 (seforim-schema7.db, no search index)
- BEFORE: upstream/dev 283ae3762. AFTER: 283ae3762 + 9b97b797b 1f6229d34 + test + fix (worktree at e43c5ea7c; the later amended test commit only adds test/theme/white_selected_test.dart, lib identical)
- window 1280x800, DPR 1.0, text scale 1.0. Narrow = drag of the panel's ResizableDragHandle by 58 px (318 -> 265.8 content)
- PNGs: qa-shots/seg8506-real @ a6bc46135cb50a593efe79ee975d68ed0fdc40f9: before/after_panel350.png, before/after_panel_narrow.png (1280x800), seg8506_panel350_after_before.png, seg8506_panel_narrow_after_before.png (760x230, crop 380x230+830+330, after left)
- BEFORE run: 'indexing=2' = an indexing text was on screen (no search index installed; owner said acceptable); AFTER run indexing=0. After-teardown StateErrors in BEFORE come from IndexingBloc after close (test end), not from the panel. No FLUTTER ERROR lines.

## BEFORE log
```
lib=/root/.local/share/otzaria/books
loaded "ברכות" shape=true
rail [ספרייה=1, חיפוש=1, הגדרות=1]
dpr=1.0 textScale=1.0
settings button=1
w350 panel=861.0,-11.4 318.0x1015.5
w350 scope tiles=1
w350 tile=861.0,376.6 318.0x130.0
w350 segmented rows=1
  w350 row 877.0,454.6 286.0x40.0 padding=EdgeInsets(12.0, 8.0, 12.0, 8.0) radius=BorderRadius.circular(8.0) selected={CommentatorSaveScope.book}
  w350 label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139.0,403.6 24.0x24.0
  w350 label "שמירת בחירת מפרשים": w=242.0 lines=1 longestWord=58.0 brokenWord=false clipped=false at=885.0,384.6 242.0x24.0
  w350 label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=242.0 lines=2 longestWord=59.0 brokenWord=false clipped=false at=885.0,408.6 242.0x38.0
  w350 label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1106.1,464.6 42.3x20.0
  w350 label "ספר זה בשולחן": w=47.5 lines=2 longestWord=44.2 brokenWord=false clipped=false at=1032.0,454.6 47.5x40.0
  w350 label "קטגוריה": w=47.5 lines=2 longestWord=47.6 brokenWord=false clipped=false at=960.5,454.6 47.5x40.0
  w350 label "לשונית זו": w=47.5 lines=2 longestWord=41.2 brokenWord=false clipped=false at=889.0,454.6 47.5x40.0
w350 indexing=2 progress=0
ready panel350 window=1280x800
handles=1
drag dx=58.0 panel width 318.0 -> 265.79999999999995
narrow panel=913.2,-95.2 265.8x1150.5
narrow scope tiles=1
narrow tile=913.2,356.8 265.8x181.0
narrow segmented rows=2
  narrow row 929.2,453.8 233.8x32.0 padding=EdgeInsets(12.0, 8.0, 12.0, 8.0) radius=BorderRadius.circular(8.0) selected={CommentatorSaveScope.book}
  narrow row 929.2,493.8 233.8x32.0 padding=EdgeInsets(12.0, 8.0, 12.0, 8.0) radius=BorderRadius.circular(8.0) selected={}
  narrow label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139.0,393.3 24.0x24.0
  narrow label "שמירת בחירת מפרשים": w=189.8 lines=1 longestWord=58.0 brokenWord=false clipped=false at=937.2,364.8 189.8x24.0
  narrow label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=189.8 lines=3 longestWord=59.0 brokenWord=false clipped=false at=937.2,388.8 189.8x57.0
  narrow label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1083.4,459.8 42.3x20.0
  narrow label "ספר זה בשולחן": w=90.4 lines=1 longestWord=44.2 brokenWord=false clipped=false at=942.5,459.8 90.4x20.0
  narrow label "קטגוריה": w=47.6 lines=1 longestWord=47.6 brokenWord=false clipped=false at=1080.8,499.8 47.6x20.0
  narrow label "לשונית זו": w=54.0 lines=1 longestWord=41.2 brokenWord=false clipped=false at=960.6,499.8 54.0x20.0
narrow indexing=2 progress=0
ready panel_narrow window=1280x800
finished
```
## AFTER log
```
lib=/root/.local/share/otzaria/books
loaded "ברכות" shape=true
rail [ספרייה=1, חיפוש=1, הגדרות=1]
dpr=1.0 textScale=1.0
settings button=1
w350 panel=861.0,-11.4 318.0x1015.5
w350 scope tiles=1
w350 tile=861.0,376.6 318.0x130.0
w350 segmented rows=1
  w350 row 877.0,454.6 286.0x40.0 padding=EdgeInsets.all(8.0) radius=BorderRadius.circular(8.0) selected={CommentatorSaveScope.book}
  w350 label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139.0,403.6 24.0x24.0
  w350 label "שמירת בחירת מפרשים": w=242.0 lines=1 longestWord=58.0 brokenWord=false clipped=false at=885.0,384.6 242.0x24.0
  w350 label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=242.0 lines=2 longestWord=59.0 brokenWord=false clipped=false at=885.0,408.6 242.0x38.0
  w350 label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1106.1,464.6 42.3x20.0
  w350 label "ספר זה בשולחן": w=55.5 lines=2 longestWord=44.2 brokenWord=false clipped=false at=1028.0,454.6 55.5x40.0
  w350 label "קטגוריה": w=47.6 lines=1 longestWord=47.6 brokenWord=false clipped=false at=960.5,464.6 47.6x20.0
  w350 label "לשונית זו": w=54.0 lines=1 longestWord=41.2 brokenWord=false clipped=false at=885.7,464.6 54.0x20.0
w350 indexing=0 progress=0
ready panel350 window=1280x800
handles=1
drag dx=58.0 panel width 318.0 -> 265.79999999999995
narrow panel=913.2,-51.6 265.8x1101.5
narrow scope tiles=1
narrow tile=913.2,360.4 265.8x172.0
narrow segmented rows=2
  narrow row 929.2,457.4 233.8x32.0 padding=EdgeInsets(12.0, 8.0, 12.0, 8.0) radius=BorderRadius.only(topLeft: Radius.circular(8.0), topRight: Radius.circular(8.0)) selected={CommentatorSaveScope.book}
  narrow row 929.2,488.4 233.8x32.0 padding=EdgeInsets(12.0, 8.0, 12.0, 8.0) radius=BorderRadius.only(bottomLeft: Radius.circular(8.0), bottomRight: Radius.circular(8.0)) selected={}
  narrow label "": w=24.0 lines=1 longestWord=24.0 brokenWord=false clipped=false at=1139.0,396.9 24.0x24.0
  narrow label "שמירת בחירת מפרשים": w=189.8 lines=1 longestWord=58.0 brokenWord=false clipped=false at=937.2,368.4 189.8x24.0
  narrow label "המפרשים והטורים המוסתרים יחולו על "ברכות" בכל שולחנות העבודה": w=189.8 lines=3 longestWord=59.0 brokenWord=false clipped=false at=937.2,392.4 189.8x57.0
  narrow label "ספר זה": w=42.3 lines=1 longestWord=24.9 brokenWord=false clipped=false at=1083.4,463.4 42.3x20.0
  narrow label "ספר זה בשולחן": w=90.4 lines=1 longestWord=44.2 brokenWord=false clipped=false at=942.5,463.4 90.4x20.0
  narrow label "קטגוריה": w=47.6 lines=1 longestWord=47.6 brokenWord=false clipped=false at=1080.8,494.4 47.6x20.0
  narrow label "לשונית זו": w=54.0 lines=1 longestWord=41.2 brokenWord=false clipped=false at=960.6,494.4 54.0x20.0
narrow indexing=0 progress=0
ready panel_narrow window=1280x800
finished
```
## watch.log
```
15:19:12 watching /tmp/w/shots/d_before
15:21:26 captured panel350 wid=8388611 size=1280x800
15:21:39 captured panel_narrow wid=8388611 size=1280x800
15:21:40 finished
15:22:05 watching /tmp/w/shots/d_after
15:27:10 captured panel350 wid=8388611 size=1280x800
15:27:21 captured panel_narrow wid=8388611 size=1280x800
15:27:21 finished
```
## harness: integration_test/shots_seg8506_test.dart (local only)
```dart
// Local-only helper for #8496 measurements/screenshots (never committed).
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
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/settings/widgets/settings_card.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_settings_panel.dart';
import 'package:otzaria/widgets/layout/context_overlay_panel.dart';
import 'package:otzaria/widgets/layout/resizable_drag_handle.dart';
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

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(
    tester,
    () => done.existsSync(),
    timeout: const Duration(seconds: 90),
  );
}


String _r(Rect r) =>
    '${r.left.toStringAsFixed(1)},${r.top.toStringAsFixed(1)} ${r.width.toStringAsFixed(1)}x${r.height.toStringAsFixed(1)}';

double _longestWord(RenderParagraph p, String text) {
  var longest = 0.0;
  for (final word in text.split(RegExp(r'\s+'))) {
    final tp = TextPainter(
      text: TextSpan(text: word, style: p.text.style),
      textDirection: TextDirection.rtl,
      textScaler: p.textScaler,
    )..layout();
    if (tp.width > longest) longest = tp.width;
    tp.dispose();
  }
  return longest;
}

Finder _scopeTile() => find.ancestor(
  of: find.text('קטגוריה'),
  matching: find.byWidgetPredicate((w) => w is SettingsSegmentedTile),
);

void _measure(WidgetTester tester, String tag) {
  final panel = find.byType(PageShapeSettingsPanel);
  _note('$tag panel=${panel.evaluate().isEmpty ? 'MISSING' : _r(tester.getRect(panel))}');
  final tile = _scopeTile();
  _note('$tag scope tiles=${tile.evaluate().length}');
  if (tile.evaluate().length != 1) return;
  _note('$tag tile=${_r(tester.getRect(tile))}');
  final rows = find.descendant(
    of: tile,
    matching: find.byWidgetPredicate((w) => w is SegmentedButton),
  );
  _note('$tag segmented rows=${rows.evaluate().length}');
  for (final e in rows.evaluate()) {
    final sb = e.widget as SegmentedButton;
    final pad = sb.style?.padding?.resolve(const <WidgetState>{});
    final shape = sb.style?.shape?.resolve(const <WidgetState>{});
    _note(
      '  $tag row ${_r(tester.getRect(find.byWidget(sb)))} padding=$pad '
      'radius=${shape is RoundedRectangleBorder ? shape.borderRadius : shape} selected=${sb.selected}',
    );
  }
  for (final e in find
      .descendant(of: tile, matching: find.byType(RichText))
      .evaluate()) {
    final p = e.renderObject! as RenderParagraph;
    final text = p.text.toPlainText().trim();
    if (text.isEmpty || !p.hasSize) continue;
    final lw = _longestWord(p, text);
    final tp = TextPainter(
      text: p.text,
      textDirection: TextDirection.rtl,
      textScaler: p.textScaler,
      maxLines: p.maxLines,
    )..layout(maxWidth: p.size.width);
    final lines = tp.computeLineMetrics().length;
    tp.dispose();
    _note(
      '  $tag label "$text": w=${p.size.width.toStringAsFixed(1)} lines=$lines '
      'longestWord=${lw.toStringAsFixed(1)} brokenWord=${p.size.width + 0.5 < lw} '
      'clipped=${p.didExceedMaxLines} at=${_r(p.localToGlobal(Offset.zero) & p.size)}',
    );
  }
  _note('$tag indexing=${find.textContaining('אינדוקס').evaluate().length} '
      'progress=${find.byType(LinearProgressIndicator).evaluate().length}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('seg8506 scope control', timeout: Timeout.none, (tester) async {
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
    _note('lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final library = await DataRepository.instance.library;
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
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    final book = library
        .getAllBooks()
        .whereType<TextBook>()
        .firstWhere((b) => b.title == 'ברכות');
    final tab = TextBookTab(
      book: book,
      index: 0,
      commentators: const [],
      showPageShapeView: true,
    );
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 40; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded) break;
    }
    await _pumpFor(tester, const Duration(seconds: 6));
    final st = tab.bloc.state;
    _note(st is TextBookLoaded
        ? 'loaded "${st.book.title}" shape=${st.showPageShapeView}'
        : 'NOT loaded ${st.runtimeType}');
    _note('rail ${[for (final l in ['ספרייה', 'חיפוש', 'הגדרות']) '$l=${find.text(l).evaluate().length}']}');
    final mq = MediaQuery.of(ctx);
    _note('dpr=${mq.devicePixelRatio} textScale=${mq.textScaler.scale(1)}');

    final button = find.byKey(const ValueKey('reader-page-shape-settings'));
    _note('settings button=${button.evaluate().length}');
    await tester.tap(button.first);
    await _pumpFor(tester, const Duration(seconds: 3));
    final tile = _scopeTile();
    if (tile.evaluate().isNotEmpty) {
      await tester.ensureVisible(tile.first);
      Scrollable.ensureVisible(tile.evaluate().first, alignment: 0.4);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _measure(tester, 'w350');
    await _shot(tester, 'panel350');

    // A narrow panel: drag the panel's own resize handle.
    final handle = find.descendant(
      of: find.byType(ContextOverlayPanel),
      matching: find.byType(ResizableDragHandle),
    );
    _note('handles=${handle.evaluate().length}');
    final panel = find.byType(PageShapeSettingsPanel);
    final before = tester.getRect(panel).width;
    final target = double.parse(
      const String.fromEnvironment('NARROW', defaultValue: '260'),
    );
    for (final dx in [before - target, target - before]) {
      final h = handle.first;
      final c = tester.getCenter(h);
      final g = await tester.startGesture(c, kind: PointerDeviceKind.mouse);
      for (var i = 1; i <= 10; i++) {
        await g.moveTo(c + Offset(dx * i / 10, 0));
        await tester.pump(const Duration(milliseconds: 30));
      }
      await g.up();
      await _pumpFor(tester, const Duration(seconds: 2));
      final w = tester.getRect(panel).width;
      _note('drag dx=$dx panel width $before -> $w');
      if ((w - target).abs() < 20) break;
    }
    if (tile.evaluate().isNotEmpty) {
      Scrollable.ensureVisible(tile.evaluate().first, alignment: 0.4);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    _measure(tester, 'narrow');
    await _shot(tester, 'panel_narrow');
    tabs.add(CloseAllTabs());
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
