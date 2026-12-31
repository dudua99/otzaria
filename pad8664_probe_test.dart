import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' as mui;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_bloc.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_state.dart';
import 'package:otzaria/pdf_book/view/pdf_book_screen.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';
import 'package:otzaria/pdf_book/models/pdf_book_render_observation.dart';
import 'package:otzaria/pdf_book/view/book_view_turn_button.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:pdfrx/pdfrx.dart';
import '../../integration_test/support/perf_pdf_reader.dart';
import '../../integration_test/support/perf_pdf_book_reader.dart';
import '../../tool/perf_probe/make_pdf_print_preview_fixtures.dart';
import '../helpers/memory_settings_cache.dart';
import '../test_helpers/pdf_document_dispose.dart';
import '../test_helpers/stub_settings_bloc.dart';

// LOCAL PROBE (pad8664), not for a PR: recorded-like trackpad sequences into the
// real PdfBookScreen (real PDFium) and into a plain ListView (the text list
// moves through the same Scrollable drag). Prints the position per frame.
import 'package:flutter/gestures.dart';

class _Seq {
  _Seq(this.name, this.steps, {this.wheelAfter = const []});
  final String name;
  // (gap before this update in ms, pan delta y). Fingers up = negative = forward.
  final List<(int, double)> steps;
  final List<double> wheelAfter;
}

_Seq _short(int n, double total, {int ms = 170}) => _Seq(
  '$n upd ${total.toInt()}px ${ms + 8}ms',
  [for (var i = 0; i < n; i++) (ms ~/ n, -total / n)],
);

List<_Seq> _sequences() => [
  for (final n in [1, 2, 3])
    for (final total in [20.0, 40.0, 60.0, 110.0, 512.0]) _short(n, total),
  _Seq('1 upd 40px 24ms (fast)', [(16, -40)]),
  _Seq('#6985 recorded (-2,-126 @145ms)', [(16, -2), (129, -126)]),
  _Seq('11 upd 369px 162ms', [for (var i = 0; i < 11; i++) (14, -369 / 11)]),
  _Seq('slow long drag 60x-4 @16ms', [for (var i = 0; i < 60; i++) (16, -4.0)]),
  _Seq('uneven gaps 8/16/40', [for (var i = 0; i < 40; i++) ([8, 16, 40][i % 3], -6.0)]),
  _Seq('direction change', [for (var i = 0; i < 20; i++) (16, -5.0), for (var i = 0; i < 20; i++) (16, 5.0)]),
];

String _r(double v) => v.toStringAsFixed(1);

Duration _clock = const Duration(seconds: 100);

Future<void> _runSeq(WidgetTester tester, _Seq seq, Offset at, double Function() position, String label) async {
  final pointer = TestPointer(7, PointerDeviceKind.trackpad);
  final start = position();
  var fingers = 0.0;
  final rows = <String>[];
  var maxLag = 0.0, firstMoveFrame = -1, frame = 0, maxJump = 0.0, maxInputStep = 0.0;
  var prevPage = 0.0, prevStep = 0.0;
  void sample(String what) {
    final page = -(position() - start); // forward = positive, like the fingers
    final step = page - prevPage;
    if (firstMoveFrame < 0 && page.abs() > 0.5) firstMoveFrame = frame;
    if (prevStep.abs() > 0.5 && step.abs() > 2 * prevStep.abs() + 1) {
      maxJump = (step.abs() / prevStep.abs()) > maxJump ? step.abs() / prevStep.abs() : maxJump;
    }
    final lag = (-fingers) - page;
    if (lag.abs() > maxLag.abs()) maxLag = lag;
    rows.add('$frame:$what f=${_r(-fingers)} p=${_r(page)}');
    prevStep = step.abs() > 0.01 ? step : prevStep;
    prevPage = page;
    frame++;
  }
  var clock = _clock;
  await tester.sendEventToBinding(pointer.panZoomStart(at, timeStamp: clock));
  var pan = Offset.zero;
  for (final (gap, dy) in seq.steps) {
    await tester.pump(Duration(milliseconds: gap));
    clock += Duration(milliseconds: gap);
    pan += Offset(0, dy);
    fingers += dy;
    if (dy.abs() > maxInputStep) maxInputStep = dy.abs();
    await tester.sendEventToBinding(pointer.panZoomUpdate(at, pan: pan, timeStamp: clock));
    sample('u');
  }
  await tester.pump(const Duration(milliseconds: 8));
  clock += const Duration(milliseconds: 8);
  await tester.sendEventToBinding(pointer.panZoomEnd(timeStamp: clock));
  sample('end');
  final wheel = TestPointer(8, PointerDeviceKind.mouse)..hover(at);
  for (final d in seq.wheelAfter) {
    await tester.pump(const Duration(milliseconds: 16));
    await tester.sendEventToBinding(wheel.scroll(Offset(0, d), timeStamp: clock));
    fingers -= d; // wheel down = forward
    sample('w');
  }
  for (var i = 0; i < 90; i++) {
    await tester.pump(const Duration(milliseconds: 16));
    sample('a');
  }
  _clock = clock + const Duration(seconds: 5);
  final page = -(position() - start);
  // ignore: avoid_print
  print('[PAD] $label | ${seq.name} | fingers=${_r(-fingers)} pageAtEnd=${rows.firstWhere((r) => r.contains(':end')).split('p=').last} pageFinal=${_r(page)} maxLag=${_r(maxLag)} firstMoveFrame=$firstMoveFrame maxJumpRatio=${_r(maxJump)}');
  // ignore: avoid_print
  print('[PADROWS] $label | ${seq.name} | ${rows.take(80).join(' ')}');
}
void main() {
  testWidgets(
    'pad8664 trackpad sequences into the real PDF viewer',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await Settings.init(cacheProvider: MemorySettingsCache());
      await Settings.setValue(
        SettingsRepository.keyPdfBookViewByDefault,
        false,
      );
      final directory = Directory.systemTemp.createTempSync(
        'pdf-book-reader-probe-',
      );
      addTearDown(() => directory.deleteSync(recursive: true));
      const channel = MethodChannel('plugins.flutter.io/path_provider');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (_) async => directory.path);
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final originalModule = Pdfrx.pdfiumModulePath;
      final module = Platform.isWindows
          ? 'pdfium.dll'
          : Platform.isMacOS
          ? 'libpdfium_dart.dylib'
          : 'libpdfium.so';
      Pdfrx.pdfiumModulePath = File(
        'build/native_assets/${Platform.operatingSystem}/$module',
      ).absolute.path;
      addTearDown(() => Pdfrx.pdfiumModulePath = originalModule);

      final file = File('${directory.path}/reader.pdf');
      await tester.runAsync(() async {
        await pdfrxFlutterInitialize();
        await writePdfProbeFixture(file, pageCount: 30, mixed: false);
      });
      final tab = PdfBookTab(
        book: PdfBook(title: 'קורא למדידה', path: file.path),
        pageNumber: 2,
      );
      final initialController = tab.pdfViewerController;
      final tabs = TabsBloc(repository: _TabsRepository());
      // ignore: invalid_use_of_visible_for_testing_member
      tabs.emit(TabsState(tabs: [tab], currentTabIndex: 0));
      final settings = StubSettingsBloc(
        SettingsState.initial().copyWith(pdfBookViewByDefault: false),
      );
      final tour = TourCubit();
      addTearDown(tabs.close);
      addTearDown(settings.close);
      addTearDown(tour.close);

      var sawTransitionOverlay = false;
      PdfBookRenderObservation? observe() {
        final elements = find.byType(PdfBookScreen).evaluate();
        if (elements.isEmpty) return null;
        return PdfBookScreen.renderObservationOf(elements.single);
      }

      Future<void> advance() async {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 16));
        sawTransitionOverlay |= observe()?.hasTransitionOverlay ?? false;
      }

      Future<PdfBookRenderObservation> waitForBook(
        int page, {
        Duration timeout = const Duration(seconds: 45),
      }) {
        final controller = tab.pdfViewerController;
        final document = controller.isReady ? controller.document : null;
        return waitForPdfBookFinalImage(
          pageNumber: page,
          ownershipIsCurrent: () =>
              document != null &&
              identical(controller, tab.pdfViewerController) &&
              controller.isReady &&
              identical(controller.document, document),
          observe: observe,
          nextFrame: () => tester.pump(),
          timeout: timeout,
          advance: advance,
        );
      }

      PdfBookBloc? readerBloc() {
        final builders = find.descendant(
          of: find.byWidgetPredicate(
            (widget) => widget is PdfBookScreen && identical(widget.tab, tab),
          ),
          matching: find.byType(BlocBuilder<PdfBookBloc, PdfBookState>),
        );
        if (builders.evaluate().isEmpty) return null;
        return tester.element(builders.first).read<PdfBookBloc>();
      }

      final checkpoints = <String, double>{};
      await measurePdfReaderOpening(
        open: () => tester.pumpWidget(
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
        ),
        controllerReady: () {
          final state = readerBloc()?.state;
          if (state is PdfBookError) throw StateError(state.message);
          return state is PdfBookLoaded &&
              tab.pdfViewerController.isReady &&
              (observe()?.layoutReady ?? false);
        },
        controller: () => tab.pdfViewerController,
        pageNumber: 2,
        nextFrame: () => tester.pump(),
        checkpointsMs: checkpoints,
        advance: advance,
        waitForFinalImage: (remaining) async {},
      );

      for (var i = 0; i < 20; i++) {
        await advance();
      }
      final controller = tab.pdfViewerController;
      final at = tester.getCenter(find.byType(PdfBookScreen));
      double pos() => controller.value.getTranslation().y;
      for (final seq in _sequences()) {
        await _runSeq(tester, seq, at, pos, 'pdf');
        for (var i = 0; i < 10; i++) {
          await advance();
        }
      }
      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  testWidgets('pad8664 the same sequences into a ListView', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final scroll = ScrollController();
    await tester.pumpWidget(MaterialApp(home: ListView.builder(controller: scroll, itemCount: 2000, itemExtent: 40, itemBuilder: (_, i) => Text('$i'))));
    final at = tester.getCenter(find.byType(ListView));
    for (final seq in _sequences()) {
      await _runSeq(tester, seq, at, () => -scroll.offset, 'list');
    }
  });
}
class _TabsRepository implements TabsRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #loadTabs) return [];
    if (invocation.memberName == #loadCurrentTabIndex) return 0;
    return Future<void>.value();
  }
}
