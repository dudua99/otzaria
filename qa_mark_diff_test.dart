import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' show TextInputAction;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import 'package:otzaria/navigation/side_panels/side_panels_controller.dart';
import '../../test_helpers/memory_cache_provider.dart';
import 'library_panel_harness.dart';
import 'library_tree_probe.dart';

const _frame = Duration(milliseconds: 16);

void main() {
  setUp(() => Settings.init(cacheProvider: MemoryCacheProvider()));

  testWidgets('QA: marked row per frame', (tester) async {
    final log = <String>[];
    final harness =
        await LibraryPanelHarness.live(tester, library: DeepTree().library);
    void snap(String step) {
      // non-sticky rows only, each LibraryRow isMarked
      final marked = <String>[];
      for (final e in find.byType(LibraryRow).evaluate()) {
        if (isStickyCopy(e)) continue;
        final w = e.widget as LibraryRow;
        if (w.isMarked) marked.add(w.title);
      }
      log.add('$step: ${marked.join('|')} rows=${panelRowTitles(tester).length}');
    }

    Future<void> key(LogicalKeyboardKey k, String s, {int frames = 1}) async {
      if (k == LogicalKeyboardKey.enter) {
        await tester.testTextInput.receiveAction(TextInputAction.done);
      } else {
        await tester.sendKeyEvent(k);
      }
      for (var i = 0; i < frames; i++) {
        await tester.pump(_frame);
        snap('$s#$i');
      }
    }

    harness.panels.close();
    await tester.pumpAndSettle();
    harness.panels.open(SidePanel.library);
    await harness.settle(tester);
    await tester.enterText(panelSearchField, '');
    await harness.settle(tester);
    await tester.pump();
    snap('start');
    final seq = <(LogicalKeyboardKey, int)>[];
    final d = LogicalKeyboardKey.arrowDown, u = LogicalKeyboardKey.arrowUp,
        e = LogicalKeyboardKey.enter, pd = LogicalKeyboardKey.pageDown,
        pu = LogicalKeyboardKey.pageUp;
    // walk to every root, open each with Enter, move mid-animation, close
    seq.addAll([(d, 1), (e, 2), (d, 1), (d, 1), (d, 3), (u, 1), (e, 1), (d, 1),
      (d, 1), (e, 1), (u, 1), (u, 1), (u, 1), (e, 2), (d, 1), (d, 1), (d, 1),
      (e, 1), (d, 1), (e, 1), (d, 1), (d, 1), (pd, 2), (pd, 2), (pu, 1),
      (u, 1), (e, 1), (u, 1), (e, 1), (d, 4), (d, 1), (u, 1), (e, 1), (pd, 3),
      (pu, 3), (u, 1), (u, 1), (u, 1), (u, 1), (e, 1), (e, 1), (e, 1), (d, 1),
      (d, 1), (d, 1), (d, 1), (d, 1), (d, 1), (pd, 1), (pd, 1), (pd, 1)]);
    var n = 0;
    for (final (k, frames) in seq) {
      await key(k, '${n++}-${k.keyLabel}', frames: frames);
    }
    await tester.pumpAndSettle();
    snap('settled');
    for (var i = 0; i < 40; i++) {
      await key(u, 'back$i', frames: 1);
    }
    snap('opened=${harness.opened.length}');
    // ignore: avoid_print
    print('QALOG\n${log.join('\n')}\nQAEND');
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
