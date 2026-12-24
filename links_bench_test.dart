import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria_context_menu/otzaria_context_menu.dart';

// לא נשמר בענף: מדידה של פתיחת תת־תפריט "קישורים" בגדלים 59/165/374/946.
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

void main() {
  for (final n in [59, 165, 374, 946]) {
    testWidgets('bench $n', (tester) async {
      final key = GlobalKey<ContextMenuRegionState>();
      final results = <String>[];
      for (var run = 0; run < 7; run++) {
        await tester.pumpWidget(
          MaterialApp(
            key: ValueKey(run),
            home: Directionality(
              textDirection: TextDirection.rtl,
              child: Scaffold(
                body: ContextMenuRegion(
                  key: key,
                  presentation: _presentation(),
                  registerEscape: (_) => () {},
                  previewWrapper: (context, builder, close, child) =>
                      MouseRegion(child: child),
                  menuBuilder: (_, _) => [
                    AppContextMenuEntry(label: 'העתק', onTap: () {}),
                    AppContextMenuEntry(
                      label: 'קישורים',
                      childrenBuilder: () => [
                        for (var i = 0; i < n; i++)
                          AppContextMenuEntry(
                            label: 'רש"י על בראשית א, ב $i',
                            labelWidget: FutureBuilder<String>(
                              future: Future.value('רש"י על בראשית א, ב $i'),
                              builder: (context, s) => Text(
                                s.data ?? 'רש"י $i',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            onTap: () {},
                            hoverPreviewBuilder: (_) => const Text('x'),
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
        await key.currentState!.openMenuAt(const Offset(600, 100));
        await tester.pumpAndSettle();
        var built = 0;
        debugOnRebuildDirtyWidget = (e, b) => built++;
        final sw = Stopwatch()..start();
        await tester.tap(find.text('קישורים'));
        await tester.pump();
        final firstFrame = sw.elapsedMicroseconds;
        final firstBuilt = built;
        await tester.pumpAndSettle();
        debugOnRebuildDirtyWidget = null;
        final elements = find.byType(Widget, skipOffstage: false).evaluate().length;
        results.add('$n\trun$run\tfirst_frame_ms=${(firstFrame / 1000).toStringAsFixed(1)}\tbuilt_first_frame=$firstBuilt\tbuilt_total=$built\telements_open=$elements');
        await tester.pumpAndSettle();
      }
      // ignore: avoid_print
      print(results.join('\n'));
    });
  }
}
