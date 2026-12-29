import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' as widgets;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:material_ui/material_ui.dart' as mui;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/pdf_book/view/pdf_book_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:pdf/pdf.dart' as pw_pdf;
import 'package:pdf/widgets.dart' as pw;
import 'package:pdfrx/pdfrx.dart';

import '../helpers/memory_settings_cache.dart';
import '../test_helpers/stub_settings_bloc.dart';

/// Probe for #8413: wheel / trackpad / touch-drag scrolling of the real
/// PdfBookScreen with real PDFium. Prints distance moved, frames and the
/// number of widgets rebuilt per frame. Run with SCROLL_PROBE=1.
void main() {
  final enabled = Platform.environment['SCROLL_PROBE'] == '1';
  testWidgets('scroll probe 8413', (tester) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await Settings.init(cacheProvider: MemorySettingsCache());
    final directory = Directory.systemTemp.createTempSync('scroll-probe-');
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => directory.path);
    Pdfrx.pdfiumModulePath = File(
      'build/native_assets/linux/libpdfium.so',
    ).absolute.path;

    final file = File('${directory.path}/probe.pdf');
    await tester.runAsync(() async {
      await pdfrxFlutterInitialize();
      final doc = pw.Document();
      for (var p = 1; p <= 40; p++) {
        doc.addPage(
          pw.Page(
            pageFormat: pw_pdf.PdfPageFormat.a4,
            build: (_) => pw.Column(
              children: [
                for (var l = 0; l < 40; l++)
                  pw.Text('page $p line $l lorem ipsum dolor sit amet'),
              ],
            ),
          ),
        );
      }
      await file.writeAsBytes(await doc.save());
    });

    final tab = PdfBookTab(
      book: PdfBook(title: 'probe', path: file.path),
      pageNumber: 1,
    );
    final tabs = TabsBloc(repository: _TabsRepository());
    // ignore: invalid_use_of_visible_for_testing_member
    tabs.emit(TabsState(tabs: [tab], currentTabIndex: 0));
    final settings = StubSettingsBloc(SettingsState.initial());
    final tour = TourCubit();

    Future<void> advance([int ms = 16]) async {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 5)),
      );
      await tester.pump(Duration(milliseconds: ms));
    }

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          mui.DefaultMaterialLocalizations.delegate,
        ],
        home: MultiBlocProvider(
          providers: [
            BlocProvider<SettingsBloc>.value(value: settings),
            BlocProvider<TabsBloc>.value(value: tabs),
            BlocProvider<TourCubit>.value(value: tour),
          ],
          child: Scaffold(body: PdfBookScreen(tab: tab)),
        ),
      ),
    );
    for (var i = 0; i < 600 && !tab.pdfViewerController.isReady; i++) {
      await advance();
    }
    expect(tab.pdfViewerController.isReady, isTrue);
    for (var i = 0; i < 120; i++) {
      await advance();
    }
    final controller = tab.pdfViewerController;
    double y() => -controller.value.getTranslation().y;
    final viewer = find.byType(PdfViewer);
    final center = tester.getCenter(viewer);

    var rebuilt = 0;
    widgets.debugOnRebuildDirtyWidget = (element, builtOnce) => rebuilt++;
    addTearDown(() => widgets.debugOnRebuildDirtyWidget = null);

    final out = StringBuffer();
    Future<void> settle(String label, double start) async {
      var frames = 0;
      var moving = 0;
      var last = y();
      final sw = Stopwatch()..start();
      rebuilt = 0;
      for (var i = 0; i < 90; i++) {
        await advance();
        frames++;
        if ((y() - last).abs() > 0.01) moving++;
        last = y();
      }
      out.writeln(
        '$label\tmoved=${(y() - start).toStringAsFixed(1)}'
        '\tmovingFrames=$moving/$frames\trebuilt=$rebuilt'
        '\twallMs=${sw.elapsedMilliseconds}',
      );
    }

    // 1) one wheel notch
    var start = y();
    rebuilt = 0;
    tester.binding.handlePointerEvent(
      PointerScrollEvent(position: center, scrollDelta: const Offset(0, 100)),
    );
    await settle('wheel x1', start);

    // 2) five notches 40 ms apart
    start = y();
    for (var n = 0; n < 5; n++) {
      tester.binding.handlePointerEvent(
        PointerScrollEvent(position: center, scrollDelta: const Offset(0, 100)),
      );
      await advance(40);
    }
    await settle('wheel x5', start);

    // 3) trackpad pan, 20 updates of 10 px
    start = y();
    final tp = TestPointer(7, PointerDeviceKind.trackpad);
    tester.binding.handlePointerEvent(tp.panZoomStart(center));
    for (var i = 1; i <= 20; i++) {
      tester.binding.handlePointerEvent(
        tp.panZoomUpdate(center, pan: Offset(0, -10.0 * i)),
      );
      await advance(8);
    }
    tester.binding.handlePointerEvent(tp.panZoomEnd());
    await settle('trackpad 200px', start);

    // 4) touch drag 200 px
    start = y();
    final g = await tester.startGesture(
      center,
      kind: PointerDeviceKind.touch,
    );
    for (var i = 0; i < 20; i++) {
      await g.moveBy(const Offset(0, -10));
      await advance(8);
    }
    await g.up();
    await settle('touch drag 200px', start);

    // 5) idle frames: work done without input
    start = y();
    await settle('idle', start);

    debugPrint('PROBE8413\n$out');
    File(
      Platform.environment['PROBE_OUT'] ?? '${directory.path}/out.txt',
    ).writeAsStringSync(out.toString());
    await tester.pumpWidget(const SizedBox.shrink());
  }, skip: !enabled, timeout: const Timeout(Duration(minutes: 6)));
}

class _TabsRepository implements TabsRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #loadTabs) return [];
    if (invocation.memberName == #loadCurrentTabIndex) return 0;
    return Future<void>.value();
  }
}
