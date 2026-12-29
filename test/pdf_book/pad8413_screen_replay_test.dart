import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:material_ui/material_ui.dart' as mui;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_bloc.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_event.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_state.dart';
import 'package:otzaria/pdf_book/view/pdf_book_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';
import 'package:otzaria/tabs/utils/tab_content_vertical_drag_recognizer.dart';
import 'package:otzaria/tabs/utils/touch_tab_swipe_recognizer.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:otzaria/widgets/misc/middle_click_autoscroll.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdfrx/pdfrx.dart';

import '../helpers/memory_settings_cache.dart';
import '../test_helpers/stub_settings_bloc.dart';
import '../test_helpers/pdf_document_dispose.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('plugins.flutter.io/path_provider');
  final originalModulePath = Pdfrx.pdfiumModulePath;
  late Directory directory;
  late PdfBookTab tab;
  var tabSwipeUpdates = 0;
  var autoScrollDistance = 0.0;

  setUp(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    directory = Directory.systemTemp.createTempSync('otzaria-pdf-input-');
    final moduleName = Platform.isWindows
        ? 'pdfium.dll'
        : Platform.isMacOS
        ? 'libpdfium_dart.dylib'
        : 'libpdfium.so';
    Pdfrx.pdfiumModulePath = File(
      'build/native_assets/${Platform.operatingSystem}/$moduleName',
    ).absolute.path;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (_) async => directory.path);
    tabSwipeUpdates = 0;
    autoScrollDistance = 0.0;
  });

  tearDown(() {
    Pdfrx.pdfiumModulePath = originalModulePath;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    directory.deleteSync(recursive: true);
  });

  Future<void> pumpUntil(WidgetTester tester, bool Function() condition) async {
    for (var i = 0; i < 100 && !condition(); i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(condition(), isTrue);
  }

  Future<void> finish(WidgetTester tester) async {
    final document = tab.pdfViewerController.isReady
        ? tab.pdfViewerController.document
        : null;
    await tester.pumpWidget(const SizedBox.shrink());
    if (document != null) await disposePdfDocument(tester, document);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 30)),
    );
  }

  Future<void> pumpScreen(WidgetTester tester) async {
    final file = File('${directory.path}/book.pdf');
    await tester.runAsync(() async {
      final source = pw.Document();
      for (var page = 0; page < 8; page++) {
        source.addPage(pw.Page(build: (_) => pw.SizedBox()));
      }
      await file.writeAsBytes(await source.save());
    });
    tab = PdfBookTab(
      book: PdfBook(title: 'ספר בדיקת מחוות', path: file.path),
      pageNumber: 2,
    );
    final tabs = TabsBloc(repository: _TabsRepository());
    // ignore: invalid_use_of_visible_for_testing_member
    tabs.emit(TabsState(tabs: [tab], currentTabIndex: 0));
    final settings = StubSettingsBloc();
    final tour = TourCubit();
    addTearDown(tabs.close);
    addTearDown(settings.close);
    addTearDown(tour.close);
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
          child: MiddleClickAutoScroll(
            child: RawGestureDetector(
              gestures: {
                TabContentVerticalDragRecognizer:
                    GestureRecognizerFactoryWithHandlers<
                      TabContentVerticalDragRecognizer
                    >(
                      TabContentVerticalDragRecognizer.new,
                      (recognizer) => recognizer.onStart = (_) {},
                    ),
                TouchTabSwipeRecognizer:
                    GestureRecognizerFactoryWithHandlers<
                      TouchTabSwipeRecognizer
                    >(
                      () => TouchTabSwipeRecognizer(
                        singleFingerPansContent: () => tab.canPanHorizontally,
                      ),
                      (recognizer) =>
                          recognizer.onUpdate = (_) => tabSwipeUpdates++,
                    ),
                HorizontalDragGestureRecognizer:
                    GestureRecognizerFactoryWithHandlers<
                      HorizontalDragGestureRecognizer
                    >(
                      () => HorizontalDragGestureRecognizer(
                        supportedDevices: const {PointerDeviceKind.trackpad},
                      ),
                      (recognizer) =>
                          recognizer.onUpdate = (_) => tabSwipeUpdates++,
                    ),
              },
              child: Listener(
                onPointerSignal: (event) {
                  if (event is PointerScrollEvent &&
                      event.device == kAutoScrollSyntheticDevice) {
                    autoScrollDistance += event.scrollDelta.dy;
                  }
                },
                child: PdfBookScreen(tab: tab),
              ),
            ),
          ),
        ),
      ),
    );
    await pumpUntil(tester, () {
      final viewer = find.byType(PdfViewer);
      if (viewer.evaluate().isEmpty || !tab.pdfViewerController.isReady) {
        return false;
      }
      final bloc = tester.element(viewer).read<PdfBookBloc>();
      return bloc.state is PdfBookLoaded;
    });
    await tester.pump(const Duration(milliseconds: 300));
    await tab.pdfViewerController.goToPage(
      pageNumber: 2,
      duration: Duration.zero,
    );
    await tester.pump();
    addTearDown(() => finish(tester));
  }

  Future<void> wheel(WidgetTester tester, {double delta = 120}) async {
    await tester.sendEventToBinding(
      PointerScrollEvent(
        position: tester.getCenter(find.byType(PdfViewer)),
        scrollDelta: Offset(0, delta),
      ),
    );
    for (var frame = 0; frame < 30; frame++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
  }

  Future<List<double>> replay(
    WidgetTester tester,
    List<({List<(int, double)> updates, int endMs})> strokes, {
    required int gapMs,
    double jitter = 0,
  }) async {
    var jit = jitter;
    final controller = tab.pdfViewerController;
    double y() => -controller.value.getTranslation().y;
    final center = tester.getCenter(find.byType(PdfViewer));
    var now = 0;
    Future<void> advanceTo(int ms) async {
      while (now < ms) {
        final step = (ms - now) < 8 ? ms - now : 8;
        await tester.pump(Duration(milliseconds: step));
        now += step;
      }
    }

    final moved = <double>[];
    final start = y();
    var strokeStart = y();
    for (final s in strokes) {
      final t0 = now;
      final g = await tester.createGesture(kind: PointerDeviceKind.trackpad);
      strokeStart = y();
      await g.panZoomStart(center, timeStamp: Duration(milliseconds: t0));
      for (final (ms, pan) in s.updates) {
        await advanceTo(t0 + ms);
        jit = -jit;
        await g.panZoomUpdate(
          center,
          pan: Offset(0, pan),
          scale: 1 + jit,
          timeStamp: Duration(milliseconds: t0 + ms),
        );
      }
      await advanceTo(t0 + s.endMs);
      await g.panZoomEnd(timeStamp: Duration(milliseconds: t0 + s.endMs));
      await advanceTo(t0 + s.endMs + gapMs);
      moved.add(y() - strokeStart);
    }
    await advanceTo(now + 3000);
    moved.add(y() - start);
    return moved;
  }

  final cases = <(String, List<(int, double)>, int, int)>[
    ('sparse #6985 -2,-128/129ms', [(40, -2.0), (90, -128.0)], 129, 60),
    ('sparse #6985 -2,-128/129ms', [(40, -2.0), (90, -128.0)], 129, 400),
    ('sparse 1 update -68/121ms', [(60, -68.0)], 121, 60),
    ('sparse nudge -20/40ms', [(30, -20.0)], 40, 100),
    ('sparse nudge -12/20ms', [(12, -12.0)], 20, 100),
    ('sparse 3 upd -10,-20,-30/100ms', [(30, -10.0), (60, -20.0), (90, -30.0)], 100, 60),
    (
      'dense 15x8ms 8px',
      [for (var i = 1; i <= 15; i++) (i * 8, -8.0 * i)],
      128,
      80,
    ),
    (
      'dense slow 30x8ms 2px',
      [for (var i = 1; i <= 30; i++) (i * 8, -2.0 * i)],
      248,
      80,
    ),
  ];
  for (final jitter in [1e-3, 5e-3]) {
    testWidgets('REPLAY jitter $jitter', (tester) async {
      await tester.binding.setSurfaceSize(const Size(900, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await pumpScreen(tester);
      final zoom = tab.pdfViewerController.currentZoom;
      final updates = [for (var i = 1; i <= 15; i++) (i * 8, -8.0 * i)];
      final moved = await replay(tester, [
        for (var i = 0; i < 4; i++) (updates: updates, endMs: 128),
      ], gapMs: 80, jitter: jitter);
      // ignore: avoid_print
      print(
        'ROW\tdense 15x8ms 8px scale jitter $jitter\tgap=80\tfingers/stroke=120'
        '\tper stroke(before next)=${moved.take(4).map((m) => m.toStringAsFixed(0)).join(",")}'
        '\ttotal=${moved.last.toStringAsFixed(0)} (fingers 480)'
        '\tzoom ${zoom.toStringAsFixed(4)} -> ${tab.pdfViewerController.currentZoom.toStringAsFixed(4)}',
      );
      await finish(tester);
    });
  }
  for (final (name, updates, endMs, gapMs) in cases) {
    testWidgets('REPLAY $name gap=$gapMs', (tester) async {
      await tester.binding.setSurfaceSize(const Size(900, 700));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await pumpScreen(tester);
      final moved = await replay(tester, [
        for (var i = 0; i < 4; i++) (updates: updates, endMs: endMs),
      ], gapMs: gapMs);
      // ignore: avoid_print
      print(
        'ROW\t$name\tgap=$gapMs\tfingers/stroke=${-updates.last.$2}'
        '\tper stroke(before next)=${moved.take(4).map((m) => m.toStringAsFixed(0)).join(",")}'
        '\ttotal=${moved.last.toStringAsFixed(0)} (fingers ${-updates.last.$2 * 4})',
      );
      await finish(tester);
    });
  }
}

class _TabsRepository implements TabsRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #loadTabs) return [];
    if (invocation.memberName == #loadCurrentTabIndex) return 0;
    return Future<void>.value();
  }
}
