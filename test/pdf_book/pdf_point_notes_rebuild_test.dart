// טעינת ההערות האישיות של PDF רצה בכל פתיחה ובכל שינוי בהערות הספר.
// כשאין בה נקודה חדשה (כמו ברוב הספרים, שאין בהם הערות) המסך אינו נבנה
// מחדש; הערה עם נקודה עדיין מוסיפה את הסמן שלה.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:material_ui/material_ui.dart' as mui;
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_bloc.dart';
import 'package:otzaria/pdf_book/bloc/pdf_book_state.dart';
import 'package:otzaria/pdf_book/view/pdf_book_screen.dart';
import 'package:otzaria/personal_notes/models/personal_note.dart';
import 'package:otzaria/personal_notes/storage/personal_notes_changes.dart';
import 'package:otzaria/personal_notes/storage/personal_notes_database.dart';
import 'package:otzaria/personal_notes/utils/personal_notes_book_key.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/pdf_tab.dart';
import 'package:otzaria/tour/bloc/tour_cubit.dart';
import 'package:pdf/pdf.dart' show PdfPageFormat;
import 'package:pdf/widgets.dart' as pw;
import 'package:pdfrx/pdfrx.dart';

import '../test_helpers/empty_tabs_repository.dart';
import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/pdf_document_dispose.dart';
import '../test_helpers/stub_settings_bloc.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('plugins.flutter.io/path_provider');
  final database = PersonalNotesDatabase.instance;
  final originalModulePath = Pdfrx.pdfiumModulePath;
  late Directory directory;

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await database.close();
    directory = Directory.systemTemp.createTempSync('otzaria-pdf-point-');
    AppPaths.debugOverrideDataRootPath(directory.path);
    await Settings.setValue(
      SettingsRepository.keyDatabasesPath,
      '${directory.path}/databases',
    );
    final module = Platform.isWindows
        ? 'pdfium.dll'
        : Platform.isMacOS
        ? 'libpdfium_dart.dylib'
        : 'libpdfium.so';
    Pdfrx.pdfiumModulePath = File(
      'build/native_assets/${Platform.operatingSystem}/$module',
    ).absolute.path;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (_) async => directory.path);
  });

  tearDown(() async {
    debugOnRebuildDirtyWidget = null;
    await database.close();
    AppPaths.debugOverrideDataRootPath(null);
    await Settings.setValue(SettingsRepository.keyDatabasesPath, '');
    Pdfrx.pdfiumModulePath = originalModulePath;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    directory.deleteSync(recursive: true);
  });

  Future<void> settle(WidgetTester tester, int rounds) async {
    for (var i = 0; i < rounds; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  PersonalNote note(String id, String bookId, {PdfNoteAnchor? anchor}) =>
      PersonalNote(
        id: id,
        bookId: bookId,
        lineNumber: anchor?.pageNumber ?? 1,
        lastKnownLineNumber: null,
        pdfAnchor: anchor,
        status: PersonalNoteStatus.located,
        content: 'תוכן $id',
        contentPlain: 'תוכן $id',
        contentFormat: PersonalNoteContentFormat.plain,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      );

  /// פותח PDF של שלושה עמודים ומחזיר את הספר; המסך טעון עד הסוף.
  Future<PdfBook> openBook(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1200, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final file = File('${directory.path}/book.pdf');
    final book = PdfBook(
      id: 12,
      title: 'ספר בדיקה',
      path: file.path,
      source: BookSource.user,
    );
    await tester.runAsync(() async {
      await pdfrxFlutterInitialize();
      final pdf = pw.Document();
      for (var i = 0; i < 3; i++) {
        pdf.addPage(
          pw.Page(
            pageFormat: const PdfPageFormat(400, 500),
            build: (_) => pw.Text('${i + 1}'),
          ),
        );
      }
      await file.writeAsBytes(await pdf.save());
    });
    final tab = PdfBookTab(book: book, pageNumber: 1);
    final tabs = TabsBloc(repository: EmptyTabsRepository());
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
          child: PdfBookScreen(tab: tab),
        ),
      ),
    );
    final controller = tab.pdfViewerController;
    for (var i = 0; i < 200 && !controller.isReady; i++) {
      await settle(tester, 1);
    }
    expect(controller.isReady, isTrue);
    final bloc = tester.element(find.byType(PdfViewer)).read<PdfBookBloc>();
    for (var i = 0; i < 100 && bloc.state is! PdfBookLoaded; i++) {
      await settle(tester, 1);
    }
    expect(bloc.state, isA<PdfBookLoaded>());
    await settle(tester, 30);
    final document = controller.document;
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await disposePdfDocument(tester, document);
    });
    return book;
  }

  /// כמה פעמים נבנה המסך כולו בזמן [body].
  Future<int> screenBuilds(
    WidgetTester tester,
    Future<void> Function() body,
  ) async {
    var builds = 0;
    debugOnRebuildDirtyWidget = (element, _) {
      if (element.widget is PdfBookScreen) builds++;
    };
    try {
      await body();
    } finally {
      debugOnRebuildDirtyWidget = null;
    }
    return builds;
  }

  testWidgets('טעינת הערות בלי נקודה חדשה אינה בונה מחדש את המסך', (
    tester,
  ) async {
    final book = await openBook(tester);
    final key = personalNotesBookKey(book);
    // הערה רגילה, בלי נקודה ב-PDF: אינה משנה את הסמנים.
    await tester.runAsync(() => database.insertNote(note('plain', key)));

    final builds = await screenBuilds(tester, () async {
      PersonalNotesChanges.notify(key);
      await settle(tester, 20);
    });

    expect(builds, 0);
  });

  testWidgets('הערה חדשה עם נקודה מוסיפה את הסמן שלה', (tester) async {
    final book = await openBook(tester);
    final key = personalNotesBookKey(book);
    final anchor = PdfNoteAnchor(
      pageNumber: 1,
      x: .4,
      y: .4,
      documentId: pdfPersonalNoteDocumentId(book),
    );
    await tester.runAsync(
      () => database.insertNote(note('point', key, anchor: anchor)),
    );
    expect(find.byKey(const ValueKey('pdf-note-point')), findsNothing);

    final builds = await screenBuilds(tester, () async {
      PersonalNotesChanges.notify(key);
      await settle(tester, 20);
    });

    expect(builds, greaterThan(0));
    expect(find.byKey(const ValueKey('pdf-note-point')), findsOneWidget);
  });

  testWidgets('הזזה ומחיקה של הערה עם נקודה מעדכנות את הסמן', (
    tester,
  ) async {
    final book = await openBook(tester);
    final key = personalNotesBookKey(book);
    PdfNoteAnchor at(double x) => PdfNoteAnchor(
      pageNumber: 1,
      x: x,
      y: .4,
      documentId: pdfPersonalNoteDocumentId(book),
    );
    await tester.runAsync(
      () => database.insertNote(note('p', key, anchor: at(.2))),
    );
    PersonalNotesChanges.notify(key);
    await settle(tester, 20);
    final finder = find.byKey(const ValueKey('pdf-note-p'));
    expect(finder, findsOneWidget);
    final before = tester.getTopLeft(finder);
    await tester.runAsync(
      () => database.updateNote(note('p', key, anchor: at(.7))),
    );
    PersonalNotesChanges.notify(key);
    await settle(tester, 20);
    expect(finder, findsOneWidget);
    expect(tester.getTopLeft(finder), isNot(before));
    await tester.runAsync(() => database.deleteNote('p'));
    PersonalNotesChanges.notify(key);
    await settle(tester, 20);
    expect(finder, findsNothing);
  });
}
