import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' show ImageByteFormat;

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

String _label(int i, int longAt) =>
    i == longAt ? 'קישור ארוך מאוד מאוד מאוד מספר $i' : 'קישור $i';

class _Harness {
  _Harness(
    this.count, {
    this.longAt = -1,
    this.compact = false,
    this.textScale = 1.0,
    this.platform = TargetPlatform.linux,
    this.brightness = Brightness.light,
  });

  final int count;
  final int longAt;
  final bool compact;
  final double textScale;
  final TargetPlatform platform;
  final Brightness brightness;
  final key = GlobalKey<ContextMenuRegionState>();
  final taps = <int>[];
  final refresh = StreamController<void>.broadcast();

  /// שורה שהתווית שלה מתארכת כשהכתובת המלאה נטענת, כמו בשורת קישור.
  int lateLongAt = -1;
  final late = Completer<String>();

  List<AppContextMenuEntry> _children() => [
    for (var i = 0; i < count; i++)
      AppContextMenuEntry(
        label: _label(i, longAt),
        labelWidget: i == lateLongAt
            ? FutureBuilder<String>(
                future: late.future,
                builder: (context, snapshot) =>
                    Text(snapshot.data ?? _label(i, longAt)),
              )
            : Text(_label(i, longAt)),
        icon: i % 7 == 3 ? Icons.link : null,
        isSelected: i % 11 == 5,
        enabled: i % 13 != 6,
        onTap: () => taps.add(i),
      ),
  ];

  Future<void> mount(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(platform: platform, brightness: brightness),
        home: MediaQuery(
          data: MediaQueryData(
            size: const Size(800, 600),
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
    await key.currentState!.openMenuAt(const Offset(600, 100));
    await tester.pumpAndSettle();
    await tester.tap(find.text('קישורים'));
    await tester.pumpAndSettle();
  }

  ScrollableState scrollable(WidgetTester tester) => tester.state(
    find
        .ancestor(
          of: find.text(_label(0, longAt), skipOffstage: false),
          matching: find.byType(Scrollable),
        )
        .first,
  );

  Element panel(WidgetTester tester) => find
      .ancestor(
        of: find.byWidget(scrollable(tester).widget),
        matching: find.byType(RepaintBoundary),
      )
      .evaluate()
      .first;

  double panelWidth(WidgetTester tester) =>
      tester.getSize(find.byWidget(scrollable(tester).widget)).width;

  int builtRows() =>
      find.byType(MenuItemButton, skipOffstage: false).evaluate().length;

  Future<void> dispose() => refresh.close();
}

Future<Uint8List> _pixels(WidgetTester tester, Element element) async {
  final image = await captureImage(element);
  final bytes = await tester.runAsync(
    () => image.toByteData(format: ImageByteFormat.rawRgba),
  );
  image.dispose();
  return bytes!.buffer.asUint8List();
}

void main() {
  testWidgets('a long submenu builds only the rows near the visible area', (
    tester,
  ) async {
    final h = _Harness(1000);
    await h.mount(tester);
    // שתי שורות בתפריט הראשי + השורות הסמוכות לתצוגה בתת־התפריט.
    expect(h.builtRows(), lessThan(80));
    expect(find.text('קישור 999', skipOffstage: false), findsOneWidget);
    await h.dispose();
  });

  testWidgets('below the threshold every row is a real button at once', (
    tester,
  ) async {
    final h = _Harness(60);
    await h.mount(tester);
    expect(h.builtRows(), 60 + 1);
    await h.dispose();
  });

  testWidgets('the width follows a long label that is not built yet', (
    tester,
  ) async {
    final widths = <double>[];
    for (final (count, longAt) in [(1000, 0), (1000, 999), (20, 10)]) {
      final h = _Harness(count, longAt: longAt);
      await h.mount(tester);
      widths.add(h.panelWidth(tester));
      await h.dispose();
    }
    expect(widths[1], widths[0]);
    expect(widths[2], widths[0]);
  });

  testWidgets('the width follows a label that resolves later off screen', (
    tester,
  ) async {
    final full = _Harness(1000, longAt: 0);
    await full.mount(tester);
    final longWidth = full.panelWidth(tester);
    await full.dispose();

    final h = _Harness(1000)..lateLongAt = 900;
    await h.mount(tester);
    expect(h.panelWidth(tester), lessThan(longWidth));
    h.late.complete(_label(0, 0));
    await tester.pumpAndSettle();
    expect(h.panelWidth(tester), longWidth);
    await h.dispose();
  });

  for (final variant in [
    _Harness(300),
    _Harness(300, compact: true),
    _Harness(300, textScale: 1.5),
    _Harness(300, brightness: Brightness.dark),
    _Harness(300, platform: TargetPlatform.android),
  ]) {
    testWidgets(
      'a row looks the same before and after it is built '
      '(compact ${variant.compact}, scale ${variant.textScale}, '
      '${variant.platform.name}, ${variant.brightness.name})',
      (tester) async {
        final h = variant;
        await h.mount(tester);
        final position = h.scrollable(tester).position;
        final width = h.panelWidth(tester);
        final before = h.builtRows();
        position.jumpTo(position.maxScrollExtent / 2);
        await tester.pump();
        expect(h.builtRows(), before, reason: 'the rows are still drawn only');
        final drawn = await _pixels(tester, h.panel(tester));
        await tester.pump();
        expect(h.builtRows(), greaterThan(before));
        final built = await _pixels(tester, h.panel(tester));
        expect(built, drawn);
        expect(h.panelWidth(tester), width);
        await h.dispose();
      },
    );
  }

  testWidgets('scrolling to the end keeps the extent and opens the right row', (
    tester,
  ) async {
    final h = _Harness(500);
    await h.mount(tester);
    final position = h.scrollable(tester).position;
    final extent = position.maxScrollExtent;
    position.jumpTo(extent);
    await tester.pumpAndSettle();
    expect(position.maxScrollExtent, extent);
    await tester.tap(find.text('קישור 498'));
    await tester.pumpAndSettle();
    expect(h.taps, [498]);
    await h.dispose();
  });

  testWidgets('the keyboard walks every row and Enter opens the right one', (
    tester,
  ) async {
    final h = _Harness(200);
    await h.mount(tester);
    // הפריט הראשון בתת־התפריט מקבל את המקלדת עם חץ ימינה (RTL: שמאלה).
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pumpAndSettle();
    expect(h.key.currentState!.debugKeyboardActiveId, '1/0');
    final enabled = [
      for (var i = 0; i < 200; i++)
        if (i % 13 != 6) i,
    ];
    for (final i in enabled.skip(1)) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(h.key.currentState!.debugKeyboardActiveId, '1/$i');
      expect(
        tester.getRect(find.text('קישור $i')).bottom,
        lessThanOrEqualTo(600),
      );
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.home);
    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    await tester.pumpAndSettle();
    expect(h.key.currentState!.debugKeyboardActiveId, '1/199');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(h.taps, [199]);
    await h.dispose();
  });

  testWidgets('a refresh while scrolled keeps the rows and the offset', (
    tester,
  ) async {
    final h = _Harness(400);
    await h.mount(tester);
    final position = h.scrollable(tester).position;
    position.jumpTo(position.maxScrollExtent / 2);
    await tester.pumpAndSettle();
    final offset = position.pixels;
    final visible = find.text('קישור 200').evaluate().length;
    h.refresh.add(null);
    await tester.pumpAndSettle();
    expect(h.scrollable(tester).position.pixels, offset);
    expect(find.text('קישור 200').evaluate().length, visible);
    await h.dispose();
  });
}
