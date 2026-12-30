// מדידה מקומית בלבד: בניית עץ הנגישות הראשונה (לקוח נגישות מתחבר מאוחר).
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/theme/theme_exports.dart';

import '../helpers/memory_settings_cache.dart';
import '../navigation/small_screens/small_screens_fixture.dart';

int countNodes(SemanticsNode n) {
  var c = 1;
  n.visitChildren((ch) {
    c += countNodes(ch);
    return true;
  });
  return c;
}

int renderCount(RenderObject r) {
  var c = 1;
  r.visitChildren((ch) => c += renderCount(ch));
  return c;
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  final out = <String>[];
  tearDownAll(() {
    // ignore: avoid_print
    for (final l in out) print('SEM\t$l');
  });

  for (final screen in [SmallScreen.reader, SmallScreen.search, SmallScreen.home]) {
    for (final n in [1, 3, 10]) {
      for (final lines in [50, 200]) {
        if (screen != SmallScreen.reader && (n != 1)) continue;
        testWidgets('$screen tabs=$n lines=$lines', semanticsEnabled: false, (tester) async {
          debugSemLines = lines;
          debugSemResults = lines;
          debugSemTabs = n;
          const size = Size(1280, 800);
          await Settings.init(cacheProvider: MemorySettingsCache());
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final wrap = smallScreenProviders(tester, screen: screen, size: size);
          final cs = AppThemeData.createColorScheme(AppSeedColors.defaultLight, Brightness.light);
          await tester.pumpWidget(wrap(MaterialApp(
            localizationsDelegates: const [
              GlobalCupertinoLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: const [Locale('he', 'IL')],
            locale: const Locale('he', 'IL'),
            theme: AppThemeData.light(cs, compactMenuMode: false),
            home: const MainWindowScreen(),
          )));
          await settle(tester);
          final ro = renderCount(tester.binding.renderView);
          final c0 = debugSemUpdateChildrenCalls;
          final sw = Stopwatch()..start();
          final handle = tester.ensureSemantics();
          await tester.pump();
          sw.stop();
          final calls = debugSemUpdateChildrenCalls - c0;
          final nodes = countNodes(tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!);
          // second: one small change = scroll the reader by 30 px
          final c1 = debugSemUpdateChildrenCalls;
          final sw2 = Stopwatch()..start();
          await tester.pump(const Duration(seconds: 1));
          sw2.stop();
          out.add('$screen\ttabs=$n\tlines=$lines\trender=$ro\tnodes=$nodes\tenableCalls=$calls\tenableMs=${sw.elapsedMilliseconds}\tnextFrameCalls=${debugSemUpdateChildrenCalls - c1}');
          handle.dispose();
        });
      }
    }
  }
}
