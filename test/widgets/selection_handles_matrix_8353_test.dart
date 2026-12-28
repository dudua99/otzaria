import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/widgets/misc/app_selection_area.dart';

final _handles = find.byWidgetPredicate(
  (widget) =>
      widget is CustomPaint &&
      widget.painter.runtimeType.toString() == '_TextSelectionHandlePainter',
);

void main() {
  const text = 'בראשית ברא אלהים את השמים ואת הארץ';
  Future<String?> pump(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('he', 'IL'),
        theme: ThemeData(platform: TargetPlatform.windows),
        home: const Scaffold(
          body: Center(child: AppSelectionArea(child: Text(text))),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return null;
  }

  String sel(WidgetTester tester) {
    final r = tester.state<SelectableRegionState>(
      find.byWidgetPredicate((w) => w is SelectableRegion),
    );
    final p = r.selectionEndpoints
        .map((e) => e.point.dx.toStringAsFixed(0))
        .join(',');
    return 'endpoints=$p';
  }

  for (final kind in [
    PointerDeviceKind.touch,
    PointerDeviceKind.stylus,
    PointerDeviceKind.mouse,
  ]) {
    testWidgets('longpress $kind', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await pump(tester);
      await tester.longPress(find.text(text), kind: kind);
      await tester.pumpAndSettle();
      // ignore: avoid_print
      print(
        'LONGPRESS $kind: handles=${_handles.evaluate().length} ${sel(tester)}',
      );
    });
    testWidgets('drag $kind', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await pump(tester);
      final c = tester.getCenter(find.text(text));
      await tester.dragFrom(
        c + const Offset(60, 0),
        const Offset(-120, 0),
        kind: kind,
      );
      await tester.pumpAndSettle();
      // ignore: avoid_print
      print('DRAG $kind: handles=${_handles.evaluate().length} ${sel(tester)}');
    });
    testWidgets('doubletap+drag $kind', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await pump(tester);
      final c = tester.getCenter(find.text(text));
      await tester.tapAt(c, kind: kind);
      await tester.pump(const Duration(milliseconds: 50));
      final g = await tester.startGesture(c, kind: kind);
      await tester.pump(const Duration(milliseconds: 50));
      for (var i = 1; i <= 6; i++) {
        await g.moveBy(const Offset(-20, 0));
        await tester.pump();
      }
      await g.up();
      await tester.pumpAndSettle();
      // ignore: avoid_print
      print(
        'DOUBLETAP+DRAG $kind: handles=${_handles.evaluate().length} ${sel(tester)}',
      );
    });
  }
}
