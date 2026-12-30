import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/navigation/view/main_window_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/theme/theme_exports.dart';

import '../helpers/memory_settings_cache.dart';
import '../support/golden_fonts.dart';
import '../navigation/small_screens/small_screens_fixture.dart';

void main() {
  setUpAll(loadGoldenFonts);
  for (final screen in [SmallScreen.reader, SmallScreen.home, SmallScreen.search]) {
    testWidgets('measure $screen', (tester) async {
      await Settings.init(cacheProvider: MemorySettingsCache());
      const size = Size(1280, 800);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final wrap = smallScreenProviders(tester, screen: screen, size: size);
      await tester.pumpWidget(wrap(MaterialApp(
        localizationsDelegates: const [
          GlobalCupertinoLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('he', 'IL')],
        locale: const Locale('he', 'IL'),
        theme: AppThemeData.light(
          AppThemeData.createColorScheme(AppSeedColors.defaultLight, Brightness.light),
          compactMenuMode: false,
        ).copyWith(platform: TargetPlatform.windows),
        home: const MainWindowScreen(),
      )));
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pumpAndSettle();
      Future<void> step(String name, Size s) async {
        final before = tester.allElements.toList();
        final types = <Element, String>{for (final e in before) e: e is StatefulElement ? e.state.runtimeType.toString() : ''};
        tester.view.physicalSize = s;
        final sw = Stopwatch()..start();
        await tester.pump();
        sw.stop();
        final gone = before.where((e) => !e.mounted).toList();
        final goneStates = gone.whereType<StatefulElement>().map((e) => types[e]!).toList();
        final counts = <String, int>{};
        for (final t in goneStates) { counts[t] = (counts[t] ?? 0) + 1; }
        final top = (counts.entries.toList()..sort((a, b) => b.value - a.value)).take(6).map((e) => '${e.key}=${e.value}').join(' ');
        // ignore: avoid_print
        print('MEASURE $screen $name: ms=${sw.elapsedMilliseconds} before=${before.length} unmounted=${gone.length} states=${goneStates.length} after=${tester.allElements.length} | $top');
        await tester.pumpAndSettle();
      }
      await step('wide->narrow(500x900)', const Size(500, 900));
      await step('narrow->wide(1280x800)', const Size(1280, 800));
      await step('wide->0x0', const Size(0, 0));
      await step('0x0->wide', const Size(1280, 800));
      await step('wide->1x1', const Size(1, 1));
      await step('1x1->wide', const Size(1280, 800));
      await step('wide->narrow again', const Size(500, 900));
      await step('narrow->0x0 (minimise narrow)', const Size(0, 0));
      await step('0x0->narrow (restore narrow)', const Size(500, 900));
    });
  }
}
