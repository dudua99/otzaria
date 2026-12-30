// מדידה מקומית בלבד (לא לקומיט): צמתי נגישות ועלות flushSemantics.
import 'package:flutter/gestures.dart';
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
  int depth = 0;
  n.visitChildren((ch) {
    c += countNodes(ch);
    return true;
  });
  return c + depth * 0;
}

int maxDepth(SemanticsNode n) {
  var d = 0;
  n.visitChildren((ch) {
    final x = maxDepth(ch);
    if (x > d) d = x;
    return true;
  });
  return d + 1;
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

  Future<void> pumpApp(WidgetTester tester, SmallScreen screen, Size size) async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final wrap = smallScreenProviders(tester, screen: screen, size: size);
    final cs = AppThemeData.createColorScheme(
      AppSeedColors.defaultLight,
      Brightness.light,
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
          theme: AppThemeData.light(cs, compactMenuMode: false),
          home: const MainWindowScreen(),
        ),
      ),
    );
    await settle(tester);
  }

  Future<(int, int)> measurePump(WidgetTester tester, Future<void> Function() action) async {
    final c0 = debugSemUpdateChildrenCalls;
    final sw = Stopwatch()..start();
    await action();
    sw.stop();
    return (debugSemUpdateChildrenCalls - c0, sw.elapsedMicroseconds);
  }

  for (final screen in [SmallScreen.home, SmallScreen.reader, SmallScreen.search, SmallScreen.settings]) {
    for (final n in [100]) {
      testWidgets('$screen n=$n', (tester) async {
        debugSemLines = n;
        debugSemResults = n;
        const size = Size(1280, 800);
        await pumpApp(tester, screen, size);
        final ro = renderCount(tester.binding.renderView);
        final handle = tester.ensureSemantics();
        final (firstCalls, firstUs) = await measurePump(tester, () => tester.pump());
        await settle(tester);
        final root = tester.binding.pipelineOwner.semanticsOwner!.rootSemanticsNode!;
        final nodes = countNodes(root);
        final depth = maxDepth(root);
        // hover across the middle of the window
        final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await gesture.addPointer(location: const Offset(5, 5));
        await tester.pump();
        var hoverCalls = 0;
        var hoverUs = 0;
        for (var y = 120.0; y < 760; y += 40) {
          final (c, us) = await measurePump(tester, () async {
            await gesture.moveTo(Offset(640, y));
            await tester.pump();
          });
          hoverCalls += c;
          hoverUs += us;
        }
        debugSemRoots = [];
        debugSemMarks = [];
        final (idleCalls, idleUs) = await measurePump(tester, () => tester.pump(const Duration(seconds: 1)));
        out.add('$screen idle roots: ${debugSemRoots!.join(' ')}');
        out.add('$screen idle marks: ${debugSemMarks!.join(' || ')}');
        debugSemMarks = null;
        debugSemRoots = [];
        await gesture.moveTo(const Offset(640, 400));
        await tester.pump();
        out.add('$screen hover roots: ${debugSemRoots!.join(' ')}');
        debugSemRoots = null;
        final labels = <String>[];
        void walk(SemanticsNode n) { if (n.label.isNotEmpty) labels.add(n.label.length > 30 ? n.label.substring(0, 30) : n.label); n.visitChildren((c) { walk(c); return true; }); }
        walk(root);
        out.add('$screen labels(${labels.length}): ${labels.take(40).join(' | ')}');
        out.add('$screen\tn=$n\trender=$ro\tnodes=$nodes\tdepth=$depth\tfirstCalls=$firstCalls\tfirstMs=${firstUs ~/ 1000}\thover16Calls=$hoverCalls\thoverMs=${hoverUs ~/ 1000}\tidle1sCalls=$idleCalls');
        await gesture.removePointer();
        handle.dispose();
      });
    }
  }
}
