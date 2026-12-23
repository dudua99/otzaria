import 'dart:async';
import 'dart:io';
import 'dart:convert';

import 'package:bloc_test/bloc_test.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_protection/repository/book_protection_repository.dart';
import 'package:otzaria/core/windowing/dialog_owner.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/printing/view/printing_screen.dart';
import 'package:otzaria/printing/view/widgets/printing_widgets.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/dialogs/input_dialog.dart';
import 'package:pdf/pdf.dart' show PdfPageFormat;
import 'package:pdf/widgets.dart' as pw;
import 'package:pdfrx/pdfrx.dart';
import 'package:printing/printing.dart';
// ignore: implementation_imports
import 'package:printing/src/interface.dart';
// ignore: depend_on_referenced_packages
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import '../helpers/memory_settings_cache.dart';
import '../helpers/printing_raster_idle.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc {}

class _SettingsRepository extends Fake implements SettingsRepository {
  @override
  bool hasProtectedModePassword() => false;
}

class _ProtectedBookRepository extends Fake implements SeforimRepository {
  @override
  Future<BookProtectionTables> getBookProtectionTables() async => (
    levels: <int, int>{1: 2},
    banners: <int, String>{},
    booksByTitle: <String, List<({int id, int? categoryId})>>{
      'stream-output': [(id: 1, categoryId: null)],
    },
  );
}

class _RecordingPrinter extends PrintingPlatform {
  int requests = 0;
  Future<void> Function(LayoutCallback, PdfPageFormat)? runLayout;

  @override
  Future<bool> layoutPdf(
    Printer? printer,
    LayoutCallback onLayout,
    String name,
    PdfPageFormat format,
    bool dynamicLayout,
    bool usePrinterSettings,
    OutputType outputType,
    bool forceCustomPrintPaper,
    bool windowsModernDialog,
    PrinterPaper? paper,
  ) async {
    requests++;
    await runLayout?.call(onLayout, format);
    return false;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {
    requests++;
    throw UnsupportedError(
      'Unexpected printing call: ${invocation.memberName}',
    );
  }
}

class _FolderPicker extends FilePickerPlatform with MockPlatformInterfaceMixin {
  _FolderPicker(this.select);
  Future<String?> Function() select;
  int selections = 0;
  int byteSaves = 0;

  @override
  Future<String?> getDirectoryPath({
    String? dialogTitle,
    String? initialDirectory,
    AndroidOptions androidOptions = const AndroidOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) {
    selections++;
    return select();
  }

  @override
  Future<Uri?> saveFile({
    required String fileName,
    required Uint8List bytes,
    String mimeType = 'application/octet-stream',
    String? dialogTitle,
    String? initialDirectory,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileSaving,
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    byteSaves++;
    throw StateError('Desktop PDF export must not use the byte save API.');
  }
}

Future<void> _waitFor(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 600 && !done(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 10));
  }
  expect(done(), isTrue, reason: 'The PDF export did not settle.');
}

Future<T> _settle<T>(WidgetTester tester, Future<T> future) async {
  var done = false;
  future.then<void>(
    (_) => done = true,
    onError: (Object _, StackTrace _) => done = true,
  );
  await _waitFor(tester, () => done);
  return future;
}

String gText = '';
List<TocEntry> gToc = const [];
int gStart = 0;
int gEnd = 0;
bool gContinuous = true;

void main() {
  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  const filePicker = MethodChannel('miguelruivo.flutter.plugins.filepicker');
  final originalModule = Pdfrx.pdfiumModulePath;
  late FilePickerPlatform originalPicker;
  int? originalOwner;
  late Directory directory;
  late Directory output;
  late File input;
  late Uint8List inputBytes;
  late _FolderPicker picker;
  late bool closed;
  bool? saved;

  setUpAll(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
    final module = Platform.isWindows
        ? 'pdfium.dll'
        : Platform.isMacOS
        ? 'libpdfium_dart.dylib'
        : 'libpdfium.so';
    Pdfrx.pdfiumModulePath = File(
      'build/native_assets/${Platform.operatingSystem}/$module',
    ).absolute.path;
    final document = pw.Document();
    for (var page = 1; page <= 5; page++) {
      document.addPage(pw.Page(build: (_) => pw.Text('page $page')));
    }
    inputBytes = await document.save();
  });

  setUp(() async {
    await Settings.setValue<int>('key-print-destination', 0);
    directory = Directory.systemTemp.createTempSync('otzaria-file-export-');
    output = Directory('${directory.path}/output')..createSync();
    input = File('${directory.path}/input.pdf')..writeAsBytesSync(inputBytes);
    picker = _FolderPicker(() async => output.path);
    originalPicker = FilePickerPlatform.instance;
    FilePickerPlatform.instance = picker;
    originalOwner = DialogOwner.hwnd();
    DialogOwner.mainWindowHwnd = 101;
    closed = false;
    saved = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProvider, (_) async => directory.path);
    if (Platform.isMacOS) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(filePicker, (call) async {
            if (call.method == 'dir') return picker.getDirectoryPath();
            throw StateError('Unexpected byte picker: ${call.method}');
          });
    }
  });

  tearDown(() {
    PrintingScreen.debugOnPrintBlocks = null;
    FilePickerPlatform.instance = originalPicker;
    DialogOwner.mainWindowHwnd = originalOwner;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pathProvider, null);
    if (Platform.isMacOS) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(filePicker, null);
    }
    directory.deleteSync(recursive: true);
  });

  tearDownAll(() => Pdfrx.pdfiumModulePath = originalModule);

  Future<void> dispose(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await drainPrintingRasterQueue(tester);
    expect(tester.takeException(), isNull);
  }

  Future<void Function(String)> open(
    WidgetTester tester, {
    Future<Uint8List> Function()? create,
    Future<Uint8List> Function(bool Function() isCancelled)? createWithMargin,
    int? initialPage,
    bool isBookView = false,
    bool text = false,
    TextBook? book,
  }) async {
    tester.view.physicalSize = const Size(1600, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(() => dispose(tester));
    await tester.runAsync(pdfrxFlutterInitialize);
    final settings = _MockSettingsBloc();
    whenListen(
      settings,
      const Stream<SettingsState>.empty(),
      initialState: SettingsState.initial(),
    );
    final data = Future.value(gText);
    final Future<Uint8List> Function(PdfPageFormat)? createOverride =
        create == null ? null : (_) => create();
    var path = input.path;
    late StateSetter replace;
    await tester.pumpWidget(
      RepositoryProvider<SettingsRepository>.value(
        value: _SettingsRepository(),
        child: BlocProvider<SettingsBloc>.value(
          value: settings,
          child: MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(0.5)),
              child: child!,
            ),
            home: Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  child: const Text('open'),
                  onPressed: () async {
                    saved = await showDialog<bool>(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => StatefulBuilder(
                        builder: (context, setState) {
                          replace = setState;
                          return PrintingScreen(
                            data: data,
                            bookId: 'stream-output',
                            book: book,
                            pdfFilePath:
                                create != null ||
                                    createWithMargin != null ||
                                    text
                                ? null
                                : path,
                            createPdfOverride: createOverride,
                            // נבנה מחדש בכל החלפה, כך שהחלפת המקור מבטלת שמירה.
                            createPdfOverrideWithMargin:
                                createWithMargin == null
                                ? null
                                : (_, _, isCancelled) =>
                                      createWithMargin(isCancelled),
                            pdfOverrideCache: createWithMargin == null
                                ? PrintPdfOverrideCache.reusable
                                : PrintPdfOverrideCache.perRequest,
                            initialPage: initialPage,
                            isBookView: isBookView,
                            startLine: gStart,
                            endLine: gEnd,
                            tableOfContents: gToc,
                            supportsContinuousText: true,
                            initialContinuousText: gContinuous,
                          );
                        },
                      ),
                    );
                    closed = true;
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    return (replacement) => replace(() => path = replacement);
  }

  bool settingsBlocked(WidgetTester tester) => tester
      .widgetList<IgnorePointer>(
        find.ancestor(
          of: find.byType(PrintingPagesPerSheetDropdownRow),
          matching: find.byType(IgnorePointer),
        ),
      )
      .any((widget) => widget.ignoring);

  Future<void> chooseName(WidgetTester tester) async {
    await _waitFor(
      tester,
      () => find.byType(InputDialog).evaluate().isNotEmpty,
    );
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'stream-output.pdf',
    );
    await tester.tap(find.text('שמור'));
    await tester.pump();
  }


  Future<(String, int, int)> run(WidgetTester tester, String book, int start, int end, bool continuous, String outName) async {
    gText = File('/root/q/$book.txt').readAsStringSync();
    gToc = [
      for (final e in jsonDecode(File('/root/q/${book}_toc.json').readAsStringSync()) as List)
        TocEntry(text: e[0] as String, index: e[1] as int, level: e[2] as int),
    ];
    gStart = start;
    gEnd = end;
    gContinuous = continuous;
    var blocks = 0;
    PrintingScreen.debugOnPrintBlocks = (b) {
      blocks = b.length;
      File('/root/q/out/$outName.blocks.txt').writeAsStringSync(
          b.map((x) => '${x['kind']}\t${x['text'] ?? x['title']}').join('\n'));
    };
    final sw = Stopwatch()..start();
    await open(tester, text: true);
    await _waitFor(tester, () => find.byType(RawImage).evaluate().isNotEmpty);
    sw.stop();
    await tester.tap(find.text('שמירה'));
    await chooseName(tester);
    await _waitFor(tester, () => closed);
    expect(saved, isTrue);
    await dispose(tester);
    final f = File('${output.path}/stream-output.pdf');
    f.copySync('/root/q/out/$outName.pdf');
    return (f.path, blocks, sw.elapsedMilliseconds);
  }

  for (final c in [true, false]) {
    testWidgets('psalm119 continuous=$c', (tester) async {
      final r = await run(tester, 'psalms', 2142, 2319, c, 'ps119_$c');
      // ignore: avoid_print
      print('RESULT ps119 continuous=$c blocks=${r.$2}');
    });
  }

  for (var k = 0; k < 3; k++) {
    for (final c in [true, false]) {
      testWidgets('psalms whole continuous=$c run=$k', (tester) async {
        final r = await run(tester, 'psalms', 0, 2678, c, 'psalms_$c');
        // ignore: avoid_print
        print('RESULT psalms continuous=$c run=$k blocks=${r.$2} ms=${r.$3}');
      });
    }
  }
  testWidgets('berakhot chapter 1 continuous', (tester) async {
    final r = await run(tester, 'berakhot', 0, 640, true, 'berakhot_true');
    // ignore: avoid_print
    print('RESULT berakhot blocks=${r.$2} ms=${r.$3}');
  });
}
