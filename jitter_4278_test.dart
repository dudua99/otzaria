// Local-only measurement harness for #4278 (never committed).
// Real Linux app: slow scrolling in Settings, in the reading-settings panel and in a
// zoomed PDF; per frame it records the scroll offset / viewer matrix and the global
// position of visible texts, and reports reversals, jumps and layout shifts.
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/custom_title_bar.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_bloc.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_event.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/panels/reading_settings_panel.dart';
import 'package:otzaria/settings/widgets/settings_tab_scroll_view.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('OUT_DIR');
const _pdf = String.fromEnvironment('PDF');

void _note(String s) {
  // ignore: avoid_print
  print('[J] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 16));
  }
}

Future<bool> _waitUntil(WidgetTester tester, bool Function() ok,
    {Duration timeout = const Duration(seconds: 60)}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) return false;
    await tester.pump(const Duration(milliseconds: 50));
  }
  return true;
}

Rect? _rect(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
  return ro.localToGlobal(Offset.zero) & ro.size;
}

int _pointer = 900;
late WidgetTester _t;
Future<void> _send(PointerEvent e) => _t.sendEventToBinding(e);

typedef Sender = Future<void> Function(int step, Offset at);

Sender wheel(double dy) => (step, at) async {
      await _send(PointerScrollEvent(
          position: at, scrollDelta: Offset(0, dy), kind: PointerDeviceKind.mouse));
    };

/// trackpad pan: one start, [px] logical px per update, end on the last step.
Sender trackpad(double px, int steps) {
  late int p;
  var total = 0.0;
  return (step, at) async {
    if (step == 0) {
      p = _pointer++;
      await _send(
          PointerPanZoomStartEvent(pointer: p, position: at));
    }
    total -= px;
    await _send(PointerPanZoomUpdateEvent(
        pointer: p, position: at, pan: Offset(0, total), panDelta: Offset(0, -px)));
    if (step == steps - 1) {
      await _send(
          PointerPanZoomEndEvent(pointer: p, position: at));
    }
  };
}

/// Moves a scrollable slowly and checks that everything visible moves together by
/// exactly the offset change.
Future<void> measureScrollable(WidgetTester tester, String label, Finder scrollableF,
    Sender send, int steps, {int framesPerStep = 2}) async {
  if (scrollableF.evaluate().isEmpty) {
    _note('$label: NO SCROLLABLE');
    return;
  }
  final st = tester.state<ScrollableState>(scrollableF.first);
  final pos = st.position;
  pos.jumpTo(pos.minScrollExtent);
  await _pumpFor(tester, const Duration(milliseconds: 400));
  final vp = _rect(st.context as Element)!;
  final texts = find
      .descendant(of: scrollableF.first, matching: find.byType(RichText))
      .evaluate()
      .where((e) {
        final r = _rect(e);
        return r != null && r.top > vp.top + 40 && r.bottom < vp.bottom - 200 && r.height > 4;
      })
      .take(8)
      .toList();
  final at = vp.center;
  _note('$label: viewport=$vp maxExtent=${pos.maxScrollExtent.toStringAsFixed(1)} texts=${texts.length} dpr=${tester.view.devicePixelRatio}');
  var prevPix = pos.pixels;
  var prevMax = pos.maxScrollExtent;
  final prevTops = [for (final e in texts) _rect(e)?.top];
  final prevLefts = [for (final e in texts) _rect(e)?.left];
  var reversals = 0, mismatch = 0, leftShift = 0, extentChanges = 0, frames = 0;
  var maxMis = 0.0, maxLeft = 0.0, fractional = 0;
  final deltas = <double>[];
  for (var s = 0; s < steps; s++) {
    await send(s, at);
    for (var f = 0; f < framesPerStep; f++) {
      await tester.pump(const Duration(milliseconds: 16));
      frames++;
      final pix = pos.pixels;
      final d = pix - prevPix;
      if (d < -0.001) reversals++;
      if ((pix * tester.view.devicePixelRatio) % 1 > 0.001) fractional++;
      if (d.abs() > 0.0001) deltas.add(d);
      if ((pos.maxScrollExtent - prevMax).abs() > 0.01) extentChanges++;
      prevMax = pos.maxScrollExtent;
      for (var i = 0; i < texts.length; i++) {
        final r = _rect(texts[i]);
        if (r == null || prevTops[i] == null) continue;
        final mis = ((r.top - prevTops[i]!) + d).abs();
        if (mis > 0.01) {
          mismatch++;
          maxMis = math.max(maxMis, mis);
        }
        final dl = (r.left - prevLefts[i]!).abs();
        if (dl > 0.01) {
          leftShift++;
          maxLeft = math.max(maxLeft, dl);
        }
        prevTops[i] = r.top;
        prevLefts[i] = r.left;
      }
      prevPix = pix;
    }
  }
  await _pumpFor(tester, const Duration(milliseconds: 600));
  final mn = deltas.isEmpty ? 0 : deltas.reduce(math.min);
  final mx = deltas.isEmpty ? 0 : deltas.reduce(math.max);
  _note('$label: frames=$frames moved=${pos.pixels.toStringAsFixed(2)} reversals=$reversals '
      'textMismatchFrames=$mismatch maxMismatch=${maxMis.toStringAsFixed(3)} '
      'leftShiftFrames=$leftShift maxLeftShift=${maxLeft.toStringAsFixed(3)} '
      'extentChanges=$extentChanges fractionalPhysPixFrames=$fractional '
      'delta[min=${mn.toStringAsFixed(3)} max=${mx.toStringAsFixed(3)} n=${deltas.length}]');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('jitter #4278', timeout: Timeout.none, (tester) async {
    _t = tester;
    FlutterError.onError = (d) => _note('FLUTTER ERROR ${d.exceptionAsString()}');
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final nav = ctx.read<NavigationBloc>();
    await _pumpFor(tester, const Duration(seconds: 8));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) await tester.tap(skip.first);
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 300));
    }
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await windowManager.setSize(const Size(1366, 768));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));

    // ── 1. Settings screen, every tab ─────────────────────────────
    nav.add(const NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 3));
    final tabLabels = ['תצוגה', 'ספרייה', 'כללי', 'מערכת', 'קיצורי מקלדת'];
    for (final label in [null, ...tabLabels]) {
      if (label != null) {
        final f = find.text(label);
        if (f.evaluate().isEmpty) {
          _note('settings tab "$label" not found');
          continue;
        }
        await tester.tap(f.first, warnIfMissed: false);
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      final sf = find.descendant(
          of: find.byType(SettingsTabScrollView), matching: find.byType(Scrollable));
      final name = 'settings[${label ?? 'first'}]';
      await measureScrollable(tester, '$name wheel4', sf, wheel(4), 60);
      await measureScrollable(tester, '$name wheel50', sf, wheel(50), 12, framesPerStep: 12);
      await measureScrollable(tester, '$name trackpad0.5', sf, trackpad(0.5, 150), 150, framesPerStep: 1);
      await measureScrollable(tester, '$name trackpad0.3', sf, trackpad(0.3, 150), 150, framesPerStep: 1);
    }

    // ── 2. Reading settings panel (title bar button) over a book ──
    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().firstWhere((b) => b.title == 'ברכות');
    tabs.add(AddTab(TextBookTab(book: book, index: 0, commentators: const [], splitedView: false)));
    nav.add(const NavigateToScreen(Screen.reading));
    await _pumpFor(tester, const Duration(seconds: 5));
    tester.widget<CustomTitleBar>(find.byType(CustomTitleBar)).onReadingSettingsPressed!();
    await _pumpFor(tester, const Duration(seconds: 3));
    final pf = find.descendant(of: find.byType(ReadingSettingsPanel), matching: find.byType(Scrollable));
    _note('reading panel scrollables=${pf.evaluate().length}');
    await measureScrollable(tester, 'readingPanel wheel4', pf, wheel(4), 60);
    await measureScrollable(tester, 'readingPanel wheel50', pf, wheel(50), 12, framesPerStep: 12);
    await measureScrollable(tester, 'readingPanel trackpad0.5', pf, trackpad(0.5, 150), 150, framesPerStep: 1);
    tester.widget<CustomTitleBar>(find.byType(CustomTitleBar)).onReadingSettingsPressed!();
    await _pumpFor(tester, const Duration(seconds: 2));

    // ── 3. PDF zoomed in ──────────────────────────────────────────
    tabs.add(RemoveTabs(List.of(tabs.state.tabs)));
    await _pumpFor(tester, const Duration(seconds: 1));
    final pdfTab = PdfBookTab(book: PdfBook(title: 'zoomtest', path: _pdf), pageNumber: 1);
    tabs.add(AddTab(pdfTab));
    nav.add(const NavigateToScreen(Screen.reading));
    final ready = await _waitUntil(tester, () => pdfTab.pdfViewerController.isReady,
        timeout: const Duration(seconds: 60));
    await _pumpFor(tester, const Duration(seconds: 3));
    final ctl = pdfTab.pdfViewerController;
    _note('pdf ready=$ready');
    if (!ready) {
      File('$_dir/finished.txt').writeAsStringSync('ok');
      return;
    }
    final viewer = find.byType(PdfViewer);
    final vrect = _rect(viewer.evaluate().first)!;
    final bloc = tester.element(viewer).read<PdfBookBloc>();

    String mtx() {
      final m = ctl.value;
      return 'zoom=${m.getMaxScaleOnAxis().toStringAsFixed(3)} tx=${m.getTranslation().x.toStringAsFixed(2)} ty=${m.getTranslation().y.toStringAsFixed(2)}';
    }

    Future<void> trackMatrix(String label, Future<void> Function() action, {int frames = 90, double? expectSign}) async {
      var prev = ctl.value.clone();
      var reversalsY = 0, reversalsX = 0, scaleReversals = 0, maxJump = 0.0, n = 0;
      double? signY, signX, signS;
      await action();
      for (var f = 0; f < frames; f++) {
        await tester.pump(const Duration(milliseconds: 16));
        final m = ctl.value;
        final dy = m.getTranslation().y - prev.getTranslation().y;
        final dx = m.getTranslation().x - prev.getTranslation().x;
        final ds = m.getMaxScaleOnAxis() - prev.getMaxScaleOnAxis();
        if (dy.abs() > 0.001) {
          n++;
          final sy = dy.sign;
          if (signY != null && sy != signY) reversalsY++;
          signY = sy;
          maxJump = math.max(maxJump, dy.abs());
        }
        if (dx.abs() > 0.001) {
          final sx = dx.sign;
          if (signX != null && sx != signX) reversalsX++;
          signX = sx;
        }
        if (ds.abs() > 0.0001) {
          final ss = ds.sign;
          if (signS != null && ss != signS) scaleReversals++;
          signS = ss;
        }
        prev = m.clone();
      }
      _note('pdf $label: ${mtx()} movingFrames=$n reversalsY=$reversalsY reversalsX=$reversalsX scaleReversals=$scaleReversals maxStepY=${maxJump.toStringAsFixed(2)}');
    }

    _note('pdf start ${mtx()} viewer=$vrect');
    // zoom in with the toolbar zoom (animated) three times
    for (var i = 0; i < 3; i++) {
      await trackMatrix('ZoomIn#$i', () async => bloc.add(ZoomIn()), frames: 40);
    }
    // Ctrl+wheel zoom in (the usual laptop way)
    for (var i = 0; i < 2; i++) {
      await trackMatrix('ctrlWheelZoom#$i', () async {
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await _send(PointerScrollEvent(
            position: vrect.center, scrollDelta: const Offset(0, -50), kind: PointerDeviceKind.mouse));
        await tester.pump(const Duration(milliseconds: 16));
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      }, frames: 40);
    }
    // slow wheel scrolling while zoomed
    await trackMatrix('wheel4 x60', () async {}, frames: 1);
    for (final dy in [4.0, 50.0]) {
      var prevY = ctl.value.getTranslation().y;
      var rev = 0, maxStep = 0.0;
      double? sgn;
      for (var s = 0; s < 40; s++) {
        await _send(PointerScrollEvent(
            position: vrect.center, scrollDelta: Offset(0, dy), kind: PointerDeviceKind.mouse));
        for (var f = 0; f < 3; f++) {
          await tester.pump(const Duration(milliseconds: 16));
          final y = ctl.value.getTranslation().y;
          final d = y - prevY;
          if (d.abs() > 0.001) {
            if (sgn != null && d.sign != sgn) rev++;
            sgn = d.sign;
            maxStep = math.max(maxStep, d.abs());
          }
          prevY = y;
        }
      }
      await _pumpFor(tester, const Duration(milliseconds: 600));
      _note('pdf wheel$dy x40: ${mtx()} reversalsY=$rev maxStepY=${maxStep.toStringAsFixed(2)}');
    }
    // slow trackpad pan while zoomed
    {
      final p = _pointer++;
      var prevY = ctl.value.getTranslation().y;
      var rev = 0, maxStep = 0.0, total = 0.0;
      double? sgn;
      await _send(PointerPanZoomStartEvent(pointer: p, position: vrect.center));
      for (var s = 0; s < 150; s++) {
        total -= 0.5;
        await _send(PointerPanZoomUpdateEvent(
            pointer: p, position: vrect.center, pan: Offset(0, total), panDelta: const Offset(0, -0.5)));
        await tester.pump(const Duration(milliseconds: 16));
        final y = ctl.value.getTranslation().y;
        final d = y - prevY;
        if (d.abs() > 0.001) {
          if (sgn != null && d.sign != sgn) rev++;
          sgn = d.sign;
          maxStep = math.max(maxStep, d.abs());
        }
        prevY = y;
      }
      await _send(PointerPanZoomEndEvent(pointer: p, position: vrect.center));
      await trackMatrix('trackpad end fling', () async {}, frames: 60);
      _note('pdf trackpad0.5 x150: ${mtx()} reversalsY=$rev maxStepY=${maxStep.toStringAsFixed(2)}');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
