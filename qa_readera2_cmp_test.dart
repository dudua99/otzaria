import 'dart:async';
import 'dart:ui' show ImageByteFormat;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria_context_menu/otzaria_context_menu.dart';

MenuPresentation _presentation() => MenuPresentation(
  metrics: AppMenuMetrics.create(compactMenus: false),
  borderRadius: BorderRadius.circular(8),
  iconBuilder: (context, icon, size, color, mirrorForRtl) =>
      Icon(icon, size: size, color: color),
  selectedMarkBuilder: (context, size, color) => const Text('✓'),
  submenuArrowBuilder: (context, openToRight, size, color) =>
      Text(openToRight ? '›' : '‹'),
  downArrowBuilder: (context, size, color) => const Text('⌄'),
);

int _hash(List<int> b) {
  var h = 0x811c9dc5;
  for (final x in b) {
    h = ((h ^ x) * 0x01000193) & 0xffffffff;
  }
  return h;
}

Future<String> _shot(WidgetTester tester) async {
  final image = await captureImage(find.byType(Overlay).evaluate().first);
  final bytes = await tester.runAsync(
    () => image.toByteData(format: ImageByteFormat.rawRgba),
  );
  image.dispose();
  final panels = find.byType(Scrollable).evaluate().map((e) => tester.getRect(find.byWidget(e.widget)).toString()).join(';');
  return '${_hash(bytes!.buffer.asUint8List())} $panels';
}

void main() {
  final theme = ValueNotifier<Brightness>(Brightness.light);
  Future<GlobalKey<ContextMenuRegionState>> mount(
    WidgetTester tester,
    Size size,
    Completer<AppContextMenuEntry?>? deferred,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    final key = GlobalKey<ContextMenuRegionState>();
    await tester.pumpWidget(
      ValueListenableBuilder<Brightness>(
        valueListenable: theme,
        builder: (context, b, _) => MaterialApp(
          theme: ThemeData(brightness: b),
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: ContextMenuRegion(
                key: key,
                presentation: _presentation(),
                registerEscape: (handler) => () {},
                menuBuilder: (_, _) => [
                  for (var i = 0; i < 14; i++)
                    AppContextMenuEntry(label: 'פעולה מספר $i', onTap: () {}),
                  if (deferred != null)
                    AppContextMenuEntry(
                      label: 'נדחה',
                      deferredEntry: deferred.future,
                    ),
                ],
                child: const SizedBox.expand(),
              ),
            ),
          ),
        ),
      ),
    );
    return key;
  }

  testWidgets('QA cmp', (tester) async {
    addTearDown(tester.view.reset);
    final out = <String>[];
    const big = Size(1280, 800);
    for (final at in const [Offset(20, 20), Offset(1260, 20), Offset(20, 780), Offset(1260, 780), Offset(640, 400)]) {
      for (final kind in [PointerDeviceKind.mouse, PointerDeviceKind.touch]) {
        final c = Completer<AppContextMenuEntry?>();
        final key = await mount(tester, big, c);
        await key.currentState!.openMenuAt(at, kind: kind);
        await tester.pump();
        out.add('open $at $kind f1 ${await _shot(tester)}');
        await tester.pumpAndSettle();
        out.add('open $at $kind settled ${await _shot(tester)}');
        tester.view.physicalSize = const Size(700, 420);
        await tester.pump();
        out.add('shrink f1 ${await _shot(tester)}');
        c.complete(AppContextMenuEntry(label: 'פעולה שנדחתה וארוכה מאוד מאוד', onTap: () {}));
        await tester.pump();
        out.add('deferred f1 ${await _shot(tester)}');
        await tester.pumpAndSettle();
        out.add('deferred settled ${await _shot(tester)} ex=${tester.takeException()}');
        theme.value = Brightness.dark;
        await tester.pumpAndSettle();
        out.add('dark ${await _shot(tester)}');
        theme.value = Brightness.light;
        await key.currentState!.openMenuAt(const Offset(300, 200));
        await tester.pump();
        out.add('second f1 ${await _shot(tester)}');
        await tester.pumpAndSettle();
        out.add('second ${await _shot(tester)} ex=${tester.takeException()}');
        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();
      }
    }
    // dispose while the post-frame placement waits
    final key = await mount(tester, big, null);
    unawaited(key.currentState!.openMenuAt(const Offset(100, 100)));
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    await tester.pump();
    out.add('dispose ex=${tester.takeException()}');
    debugPrint('QAOUT\n${out.join('\n')}\nQAEND');
  });
}
