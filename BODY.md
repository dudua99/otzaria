<!-- אין קומיט חדש: החלק של resize לא שוחזר. ראו VERDICT.md. קוד הסריקה ששימש לבדיקה (קובץ זמני, לא לענף): -->

```dart
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/focus_repository.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:otzaria/text_book/view/text_book_screen.dart';
import 'package:otzaria/theme/theme_exports.dart';
import 'package:otzaria/widgets/navigation/nav_rail_item.dart';

import '../helpers/memory_settings_cache.dart';
import 'small_screens/small_screens_fixture.dart';

/// issue #6946: מעבר להגדרות שחרר את הטקסט שנבחר בספר, ובחזרה לעיון הבחירה
/// כבר לא הייתה.
void main() {

  Future<void> sweep(WidgetTester tester, double dpr, List<Size> sizes, String label) async {
    final otherFocus = FocusNode();
    addTearDown(otherFocus.dispose);
    final copied = <({String plainText, String htmlText})>[];
    debugSelectedTextCopyHandler = copied.add;
    addTearDown(() => debugSelectedTextCopyHandler = null);
    final previousLifecycle = tester.binding.lifecycleState;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    addTearDown(
      () => tester.binding.handleAppLifecycleStateChanged(
        previousLifecycle ?? AppLifecycleState.detached,
      ),
    );
    await Settings.init(cacheProvider: MemorySettingsCache());
    final size = Size(1280 * dpr, 672 * dpr);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.reset);
    final wrap = smallScreenProviders(
      tester,
      screen: SmallScreen.reader,
      size: size / dpr,
    );
    await tester.pumpWidget(
      wrap(
        MaterialApp(
          localizationsDelegates: const [
            GlobalCupertinoLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('he', 'IL')],
          locale: const Locale('he', 'IL'),
          theme: AppThemeData.light(
            AppThemeData.createColorScheme(
              AppSeedColors.defaultLight,
              Brightness.light,
            ),
            compactMenuMode: false,
          ).copyWith(platform: TargetPlatform.windows),
          home: Stack(
            children: [
              const MainWindowScreen(),
              Positioned(
                left: 0,
                bottom: 0,
                width: 100,
                child: Material(child: TextField(focusNode: otherFocus)),
              ),
            ],
          ),
        ),
      ),
    );
    Future<void> settle() async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> shortcut(LogicalKeyboardKey key) async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(key);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
    }

    await settle();
    final line = find
        .descendant(
          of: find.byType(TextBookViewerBloc, skipOffstage: false),
          matching: find.textContaining(
            '(ב)',
            findRichText: true,
            skipOffstage: false,
          ),
          skipOffstage: false,
        )
        .first;
    final region = find
        .ancestor(
          of: line,
          matching: find.byType(SelectableRegion, skipOffstage: false),
        )
        .first;
    String selected() {
      final text = StringBuffer();
      void visit(RenderObject object) {
        if (object is RenderParagraph) {
          final plain = object.text.toPlainText(includeSemanticsLabels: false);
          for (final selection in object.selections) {
            text.write(selection.textInside(plain));
          }
        }
        object.visitChildren(visit);
      }

      visit(tester.renderObject(region));
      return text.toString();
    }

    final rect = tester.getRect(line);
    final gesture = await tester.startGesture(
      rect.center,
      kind: PointerDeviceKind.mouse,
    );
    for (var i = 0; i < 4; i++) {
      await gesture.moveBy(const Offset(-15, 0));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pump(kDoubleTapTimeout);
    tester
        .state<SelectableRegionState>(region)
        .selectAll(SelectionChangedCause.keyboard);
    await tester.pump();
    final before = selected();
    expect(before, contains('(ב)'));
    final owner = tester.widget<SelectableRegion>(region).focusNode!;
    expect(owner.hasFocus, isTrue);

    final regionState = tester.state<SelectableRegionState>(region);
    final focus = FocusRepository.of(tester.element(find.byType(MainWindowScreen)));
    final lines = <String>[];
    for (final s in sizes) {
      tester.view.physicalSize = s * dpr;
      await tester.pump();
      focus.scheduleRestoreDebounced();
      await settle();
      final regions = find.byType(SelectableRegion, skipOffstage: false);
      final stillMounted = regionState.mounted;
      final sel = stillMounted ? selected() : '<unmounted>';
      lines.add('$label dpr=$dpr ${s.width.toInt()}x${s.height.toInt()} mounted=$stillMounted focus=${owner.hasFocus} sel=${sel.length} regions=${regions.evaluate().length} rw=${stillMounted ? tester.getRect(region).width.toInt() : -1} panes=${find.byWidgetPredicate((w) => w.runtimeType.toString() == 'AdaptiveSidePane' && (w as dynamic).isOpen == true, skipOffstage: false).evaluate().length}');
      if (sel.isEmpty || !stillMounted) break;
    }
    // ignore: avoid_print
    print(lines.join('\n'));
  }

  for (final dpr in [1.5, 1.0]) {
    testWidgets('sweep width TOC dpr $dpr', (tester) async {
      debugSweepLeftPane = true;
      addTearDown(() => debugSweepLeftPane = false);
      await sweep(tester, dpr, [for (var w = 1280.0; w >= 560; w -= 10) Size(w, 672)], 'T');
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
    testWidgets('sweep width dpr $dpr', (tester) async {
      await sweep(tester, dpr, [for (var w = 1280.0; w >= 560; w -= 10) Size(w, 672)], 'W');
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
    testWidgets('sweep height dpr $dpr', (tester) async {
      await sweep(tester, dpr, [for (var h = 672.0; h >= 300; h -= 10) Size(1280, h)], 'H');
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
    testWidgets('sweep both dpr $dpr', (tester) async {
      await sweep(tester, dpr, [for (var i = 0; i <= 40; i++) Size(1280 - i * 18.0, 672 - i * 9.0)], 'B');
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
  }
}
```

נדרש גם שינוי זמני ב-small_screens_fixture.dart: `showLeftPane: debugSweepLeftPane` (משתנה גלובלי `bool debugSweepLeftPane = false;`).
