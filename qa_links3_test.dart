import 'dart:async';
import 'dart:ui' show ImageByteFormat;
import 'package:flutter/gestures.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria_context_menu/otzaria_context_menu.dart';

MenuPresentation _presentation({bool compact = false}) => MenuPresentation(
  metrics: AppMenuMetrics.create(compactMenus: compact),
  borderRadius: BorderRadius.circular(8),
  iconBuilder: (context, icon, size, color, mirrorForRtl) =>
      Icon(icon, size: size, color: color),
  selectedMarkBuilder: (context, size, color) => const Text('✓'),
  submenuArrowBuilder: (context, openToRight, size, color) =>
      Text(openToRight ? '›' : '‹'),
  downArrowBuilder: (context, size, color) => const Text('⌄'),
);

/// תפריט "קישורים" (בגופן הבדיקות כל אות ריבוע): שורת פתיחה, מפריד, וקבוצות קישורים עם מפרידים ביניהן.
class _Harness {
  _Harness(
    this.count, {
    this.compact = false,
    this.textScale = 1.0,
    this.brightness = Brightness.light,
    this.size = const Size(800, 600),
    this.longAt = -1,
    List<int> lateAt = const [],
  }) : late = {for (final i in lateAt) i: Completer<String>()};

  int count;
  final bool compact;
  final double textScale;
  final Brightness brightness;
  final Size size;
  final int longAt;
  final key = GlobalKey<ContextMenuRegionState>();
  final taps = <int>[];
  final refresh = StreamController<void>.broadcast();
  final Map<int, Completer<String>> late;

  String Function(int i)? labelOverride;
  String label(int i) => labelOverride?.call(i) ?? (i == longAt ? '${'ק' * 12}$i' : 'ק$i');

  AppContextMenuEntry _link(int i) {
    final future = late[i]?.future;
    return AppContextMenuEntry(
      label: label(i),
      labelWidget: future == null
          ? null
          : FutureBuilder<String>(
              future: future,
              builder: (context, snapshot) => Text(
                snapshot.data ?? label(i),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
      labelFuture: future,
      enabled: i % 97 != 50,
      onTap: () => taps.add(i),
    );
  }

  List<AppContextMenuEntry> _children() => [
    AppContextMenuEntry(
      label: 'חלונית',
      icon: Icons.view_sidebar,
      onTap: () => taps.add(-1),
    ),
    const AppContextMenuEntry.divider(),
    for (var i = 0; i < count; i++) ...[
      if (i > 0 && i % 40 == 0) const AppContextMenuEntry.divider(),
      _link(i),
    ],
  ];

  Future<void> mount(WidgetTester tester) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(brightness: brightness),
        home: MediaQuery(
          data: MediaQueryData(
            size: size,
            textScaler: TextScaler.linear(textScale),
          ),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: ContextMenuRegion(
                key: key,
                presentation: _presentation(compact: compact),
                registerEscape: (handler) {
                  FocusManager.instance.addEarlyKeyEventHandler(handler);
                  return () =>
                      FocusManager.instance.removeEarlyKeyEventHandler(handler);
                },
                menuBuilder: (_, _) => [
                  AppContextMenuEntry(label: 'העתק', onTap: () {}),
                  AppContextMenuEntry(
                    label: 'קישורים',
                    childrenBuilder: _children,
                    childrenRefreshStream: refresh.stream,
                  ),
                ],
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
      ),
    );
    await key.currentState!.openMenuAt(Offset(size.width - 200, 100));
    await tester.pumpAndSettle();
    await tester.tap(find.text('קישורים'));
    await tester.pumpAndSettle();
  }

  Finder get _submenuScrollable => find.byType(Scrollable).last;

  ScrollPosition position(WidgetTester tester) =>
      tester.state<ScrollableState>(_submenuScrollable).position;

  Rect panel(WidgetTester tester) => tester.getRect(_submenuScrollable);

  int builtRows() =>
      find.byType(MenuItemButton, skipOffstage: false).evaluate().length;

  Future<Uint8List> pixels(WidgetTester tester) async {
    final image = await captureImage(
      find.byType(Overlay).evaluate().first,
    );
    final bytes = await tester.runAsync(
      () => image.toByteData(format: ImageByteFormat.rawRgba),
    );
    image.dispose();
    return bytes!.buffer.asUint8List();
  }

  Future<void> dispose() => refresh.close();
}

/// אותו תרחיש פעמיים: בנתיב הרגיל (קורא מסך פעיל) ובחלון.
Future<List<T>> _bothPaths<T>(
  WidgetTester tester,
  _Harness Function() create,
  Future<T> Function(_Harness h) run,
) async {
  final results = <T>[];
  for (final semantics in [true, false]) {
    final handle = semantics ? tester.ensureSemantics() : null;
    final h = create();
    await h.mount(tester);
    results.add(await run(h));
    await h.dispose();
    handle?.dispose();
    await tester.pumpWidget(const SizedBox());
  }
  return results;
}

/// בלי קורא מסך, כמו אצל רוב המשתמשים; הנתיב הרגיל נבדק עם [_bothPaths].
void _test(String description, WidgetTesterCallback body) =>
    testWidgets(description, body, semanticsEnabled: false);


void main() {
  _test('QA: refresh that shrinks the list while scrolled to the end', (tester) async {
    final results = await _bothPaths(tester, () => _Harness(400), (h) async {
      final position = h.position(tester);
      position.jumpTo(position.maxScrollExtent);
      await tester.pumpAndSettle();
      h.count = 100;
      h.refresh.add(null);
      await tester.pumpAndSettle();
      final err = tester.takeException();
      if (err != null) debugPrint('QAERR $err\n${(err is Error) ? err.stackTrace : ''}');
      return [err?.runtimeType.toString(), h.position(tester).pixels, h.position(tester).maxScrollExtent, h.panel(tester), await h.pixels(tester)];
    });
    expect(results[1], results[0]);
  });

  _test('QA: refresh that grows the list while scrolled', (tester) async {
    final results = await _bothPaths(tester, () => _Harness(100), (h) async {
      final position = h.position(tester);
      position.jumpTo(position.maxScrollExtent * 0.8);
      await tester.pumpAndSettle();
      h.count = 946;
      h.refresh.add(null);
      await tester.pumpAndSettle();
      final p = h.position(tester);
      final out = <Object?>[tester.takeException()?.runtimeType.toString(), p.pixels, p.maxScrollExtent, h.panel(tester), await h.pixels(tester)];
      p.jumpTo(p.maxScrollExtent);
      await tester.pump();
      out.add(await h.pixels(tester));
      return out;
    });
    expect(results[1], results[0]);
  });

  _test('QA: keyboard highlight, wheel scroll far away, then keys and Enter', (tester) async {
    final results = await _bothPaths(tester, () => _Harness(946), (h) async {
      final steps = <Object?>[];
      for (var i = 0; i < 4; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }
      steps.add(h.key.currentState!.debugKeyboardActiveId);
      final center = h.panel(tester).center;
      for (var i = 0; i < 30; i++) {
        tester.binding.handlePointerEvent(PointerScrollEvent(position: center, scrollDelta: const Offset(0, 400)));
        await tester.pump();
        steps.add(await h.pixels(tester));
      }
      await tester.pumpAndSettle();
      steps.add(h.position(tester).pixels);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      steps.add(h.key.currentState!.debugKeyboardActiveId);
      steps.add(h.position(tester).pixels);
      steps.add(await h.pixels(tester));
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      steps.add(h.taps.toList());
      return steps;
    });
    for (var i = 0; i < results[0].length; i++) {
      expect(results[1][i], results[0][i], reason: 'step $i');
    }
  });

  _test('QA: window made smaller while open', (tester) async {
    final results = await _bothPaths(tester, () => _Harness(946, size: const Size(1280, 800)), (h) async {
      final position = h.position(tester);
      position.jumpTo(position.maxScrollExtent * 0.5);
      await tester.pumpAndSettle();
      tester.view.physicalSize = const Size(900, 500);
      await tester.pumpAndSettle();
      final err = tester.takeException();
      final open = find.byType(Scrollable).evaluate().length > 1;
      return [err?.runtimeType.toString(), open, if (open) h.panel(tester), if (open) h.position(tester).pixels, await h.pixels(tester)];
    });
    expect(results[1], results[0]);
  });

  _test('QA: Tab key focus walk', (tester) async {
    final results = await _bothPaths(tester, () => _Harness(300), (h) async {
      final steps = <Object?>[];
      for (var i = 0; i < 12; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pumpAndSettle();
        final f = FocusManager.instance.primaryFocus;
        final ctx = f?.context;
        String? text;
        if (ctx != null) {
          final t = find.descendant(of: find.byWidget(ctx.widget), matching: find.byType(Text));
          text = t.evaluate().map((e) => (e.widget as Text).data).join('|');
        }
        steps.add('${h.key.currentState!.debugKeyboardActiveId} $text');
      }
      steps.add(await h.pixels(tester));
      return steps;
    });
    expect(results[1], results[0]);
  });

  _test('QA: mouse hover at rows while wheel scrolling (pixels per frame)', (tester) async {
    final results = await _bothPaths(tester, () => _Harness(946), (h) async {
      final shots = <Object>[];
      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: h.panel(tester).center);
      await gesture.moveTo(h.panel(tester).center);
      await tester.pumpAndSettle();
      for (var i = 0; i < 12; i++) {
        tester.binding.handlePointerEvent(PointerScrollEvent(position: h.panel(tester).center, scrollDelta: const Offset(0, 1500)));
        await tester.pump();
        shots.add(await h.pixels(tester));
      }
      await gesture.removePointer();
      return shots;
    });
    for (var i = 0; i < results[0].length; i++) {
      expect(results[1][i], results[0][i], reason: 'frame $i');
    }
  });

  _test('QA: late label with a line break', (tester) async {
    final results = await _bothPaths(tester, () => _Harness(400, lateAt: [5, 350]), (h) async {
      h.late[350]!.complete('קקק\nקקקקקקקקקקקקקקקק');
      await tester.pump();
      await tester.pump();
      final p = h.position(tester);
      return [h.panel(tester), p.maxScrollExtent, await h.pixels(tester)];
    });
    expect(results[1], results[0]);
  });

  _test('QA: plain labels with mixed scripts and marks', (tester) async {
    final results = await _bothPaths(tester, () {
      final h = _Harness(300);
      h.labelOverride = (i) => i == 200 ? 'רש"י על בראשית א׳, ב׳ — שׁ֣וּב 12' : (i == 30 ? 'Rashi, Genesis 1:2 abcdefgh' : 'ק$i');
      return h;
    }, (h) async {
      final p = h.position(tester);
      final out = <Object>[h.panel(tester), p.maxScrollExtent];
      p.jumpTo(p.maxScrollExtent * 0.66);
      await tester.pump();
      out.add(await h.pixels(tester));
      return out;
    });
    expect(results[1], results[0]);
  });

  for (final (from, frac, to) in [(946, 0.5, 300), (946, 0.3, 700), (400, 1.0, 61), (400, 1.0, 59), (300, 0.9, 250)]) {
    _test('QA: refresh $from -> $to at $frac', (tester) async {
      final results = await _bothPaths(tester, () => _Harness(from), (h) async {
        final position = h.position(tester);
        position.jumpTo(position.maxScrollExtent * frac);
        await tester.pumpAndSettle();
        h.count = to;
        h.refresh.add(null);
        await tester.pump();
        final first = await h.pixels(tester);
        await tester.pumpAndSettle();
        final p = h.position(tester);
        final out = <Object?>[tester.takeException()?.toString(), first, p.pixels, p.maxScrollExtent, h.panel(tester), await h.pixels(tester)];
        p.jumpTo(0);
        await tester.pump();
        out.add(await h.pixels(tester));
        return out;
      });
      for (var i = 0; i < results[0].length; i++) {
        expect(results[1][i], results[0][i], reason: 'item $i');
      }
    });
  }
}
