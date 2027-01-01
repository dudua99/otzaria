import 'package:flutter/widgets.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';

import '../../qa_probe/menu_probe.dart';
import '../../test_helpers/memory_cache_provider.dart';
import 'library_panel_harness.dart';

void main() {
  setUp(() => Settings.init(cacheProvider: MemoryCacheProvider()));
  testWidgets('probe library right click', (tester) async {
    final folder = panelCategory(
      'הלכה',
      books: (self) => [
        for (var i = 0; i < 40; i++)
          TextBook(title: 'ספר $i', category: self, heShortDesc: 'ביאור'),
      ],
    );
    final harness = await LibraryPanelHarness.live(
      tester,
      library: panelLibrary([folder]),
      options: PanelOptions(size: const Size(1200, 900)),
    );
    await tester.tap(panelRow('הלכה'));
    await harness.settle(tester);
    // ignore: avoid_print
    print('TEXTS ' + tester.widgetList<Text>(find.byType(Text)).map((t) => t.data).take(30).join('|'));
    final p = MenuProbe();
    for (var r = 0; r < 2; r++) {
      p.start();
      await tester.tap(
        panelRow('ספר 1${3 + r}'),
        buttons: kSecondaryButton,
        kind: PointerDeviceKind.mouse,
      );
      await tester.pump();
      p.stop('lib-frame1 r$r');
      p.start();
      await harness.settle(tester);
      p.stop('lib-settle r$r');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await harness.settle(tester);
    }
  });
}
