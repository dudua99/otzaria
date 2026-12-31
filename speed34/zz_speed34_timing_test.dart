// speed34 local harness (never committed): time of arrow keys and folder
// toggles in the library tree, debug JIT, relative only.
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/library/view/library_rows.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../../test_helpers/memory_cache_provider.dart';
import 'library_panel_harness.dart';

void main() {
  setUp(() => Settings.init(cacheProvider: MemoryCacheProvider()));

  testWidgets('timing', (tester) async {
    final responsa = panelCategory('שו״ת', order: 0);
    panelCategory('אחרונים', parent: responsa, books: (self) => [
      for (var i = 0; i < 200; i++) TextBook(title: 'תשובה $i', order: i, category: self),
    ]);
    final others = [
      for (var i = 0; i < 30; i++)
        panelCategory('תיקייה $i', order: i + 1,
            books: (self) => [TextBook(title: 'ספר $i', category: self)]),
    ];
    final harness = await LibraryPanelHarness.live(tester,
        library: panelLibrary([responsa, ...others]));
    await tester.tap(panelSearchField);
    await harness.settle(tester);
    var builds = 0;
    debugOnRebuildDirtyWidget = (e, _) => builds++;
    final sw = Stopwatch();
    final times = <int>[];
    for (var round = 0; round < 3; round++) {
      for (var i = 0; i < 20; i++) {
        sw..reset()..start();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();
        sw.stop();
        times.add(sw.elapsedMicroseconds);
      }
      for (var i = 0; i < 20; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pump();
      }
    }
    debugOnRebuildDirtyWidget = null;
    times.sort();
    // ignore: avoid_print
    print('SPEED34 arrow: median ${times[times.length ~/ 2]} us, builds per press ${builds ~/ 120}, rows ${find.byType(LibraryRow).evaluate().length}');
  });
}
