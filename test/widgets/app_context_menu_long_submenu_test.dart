import 'dart:typed_data';
import 'dart:ui' show ImageByteFormat;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:otzaria/widgets/misc/link_preview_overlay.dart';
import 'package:otzaria_context_menu/otzaria_context_menu.dart'
    show AppContextMenuEntry;

/// תת־תפריט "קישורים" ארוך בערכות הנושא של האפליקציה: שורה רחוקה מהתצוגה
/// מצוירת בלבד, ונראית בדיוק כמו הכפתור שנבנה במקומה (כולל עטיפת הריחוף).
void main() {
  tearDown(LinkPreviewOverlay.dismiss);

  Future<void> open(WidgetTester tester, ThemeData theme) async {
    await tester.pumpWidget(
      MaterialApp(
        key: ValueKey(theme),
        theme: theme,
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: AppContextMenuRegion(
              menuBuilder: (_, _) => [
                AppContextMenuEntry(
                  label: 'קישורים',
                  childrenBuilder: () => [
                    for (var i = 0; i < 300; i++)
                      AppContextMenuEntry(
                        label: 'רש"י על בראשית א, $i',
                        onTap: () {},
                        hoverPreviewBuilder: (_) => Text('תצוגה $i'),
                      ),
                  ],
                ),
              ],
              child: const SizedBox.expand(),
            ),
          ),
        ),
      ),
    );
    final gesture = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryButton,
    );
    await gesture.addPointer(location: const Offset(600, 100));
    addTearDown(gesture.removePointer);
    await gesture.down(const Offset(600, 100));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
    await tester.tap(find.text('קישורים'));
    await tester.pumpAndSettle();
  }

  Future<Uint8List> pixels(WidgetTester tester, Element element) async {
    final image = await captureImage(element);
    final bytes = await tester.runAsync(
      () => image.toByteData(format: ImageByteFormat.rawRgba),
    );
    image.dispose();
    return bytes!.buffer.asUint8List();
  }

  for (final (name, theme) in [
    (
      'light',
      AppThemeData.light(
        AppThemeData.createColorScheme(
          AppSeedColors.defaultLight,
          Brightness.light,
        ),
        compactMenuMode: false,
        variant: AppThemeVariant.ofSeed(AppSeedColors.defaultLight),
      ),
    ),
    (
      'light compact',
      AppThemeData.light(
        AppThemeData.createColorScheme(
          AppSeedColors.defaultLight,
          Brightness.light,
        ),
        compactMenuMode: true,
        variant: AppThemeVariant.ofSeed(AppSeedColors.defaultLight),
      ),
    ),
    (
      'dark',
      AppThemeData.dark(
        AppThemeData.createColorScheme(
          AppSeedColors.defaultDark,
          Brightness.dark,
        ),
        compactMenuMode: false,
        variant: AppThemeVariant.ofSeed(AppSeedColors.defaultDark),
      ),
    ),
  ]) {
    testWidgets('a far row is drawn exactly like its button ($name)', (
      tester,
    ) async {
      await open(tester, theme);
      int buttons() =>
          find.byType(MenuItemButton, skipOffstage: false).evaluate().length;
      expect(buttons(), lessThan(100));
      final scrollable = tester.state<ScrollableState>(
        find
            .ancestor(
              of: find.text('רש"י על בראשית א, 0'),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      final panel = find
          .ancestor(
            of: find.byWidget(scrollable.widget),
            matching: find.byType(RepaintBoundary),
          )
          .evaluate()
          .first;
      final before = buttons();
      scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
      await tester.pump();
      expect(buttons(), before);
      final drawn = await pixels(tester, panel);
      await tester.pump();
      expect(buttons(), greaterThan(before));
      expect(await pixels(tester, panel), drawn);
    });
  }
}
