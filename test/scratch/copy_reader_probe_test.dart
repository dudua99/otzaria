import 'dart:typed_data';
import 'dart:io';
import 'dart:convert';
import 'package:archive/archive.dart';
import 'package:otzaria/utils/file/document_converter.dart';
import 'package:otzaria/utils/file/document_format.dart';
import 'package:otzaria/text_book/view/widgets/selection_gutter_painter.dart';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/user_books_database_holder.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/user_content_import/repository/user_content_repository.dart';
import 'package:otzaria/user_content_import/services/user_headings_builder.dart';
import 'package:otzaria/text_book/view/reader_line/reader_line_render.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';

import '../test_helpers/memory_cache_provider.dart';
import '../test_helpers/stub_personal_notes_bloc.dart';
import '../test_helpers/stub_settings_bloc.dart';

const _content = [
  '(ח) ונח מצא חן בעיני ה׳',
  '(ט) אלה תולדת נח נח איש צדיק',
  '(י) ויולד נח שלשה בנים',
];

class _TestTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _TestTextBookBloc(super.initialState) {
    on<TextBookEvent>((event, emit) {});
  }

  @override
  final TextBookRepository repository = _Repository();
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Repository implements TextBookRepository {
  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async => const [];
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;

  setUp(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    tempDir = await Directory.systemTemp.createTemp('otzaria_heading_para');
    AppPaths.debugOverrideDataRootPath(tempDir.path);
    final db = MyDatabase.withPath(await AppPaths.resolveUserBooksDbPath());
    final raw = await db.database;
    raw.execute("INSERT INTO source (name) VALUES ('external')");
    raw.execute(
      'INSERT INTO book (categoryId, sourceId, title, filePath, fileType) '
      "VALUES (7, 1, 'ספר', '/books/ספר.txt', 'txt')",
    );
    await UserContentRepository(db).replaceBookHeadings(raw.lastInsertRowId, [
      const UserAltTocStructureData(
        key: 'Topic',
        heTitle: 'נושאים',
        entries: [
          UserAltTocEntryData(
            level: 1,
            text: 'פרשת נח',
            lineIndex: 1,
            parentIndex: null,
            hasChildren: false,
            isLastChild: true,
          ),
        ],
      ),
    ], source: 'test');
    db.close();
    await UserBooksDatabaseHolder.instance.repository;
  });

  tearDown(() async {
    await UserBooksDatabaseHolder.instance.close();
    AppPaths.debugOverrideDataRootPath(null);
    await tempDir.delete(recursive: true);
  });

  Future<void> pumpBook(
    WidgetTester tester, {
    bool preview = false,
    bool continuous = false,
    List<String> content = _content,
    ValueChanged<String?>? onSelectionChanged,
  }) async {
    final book = TextBook(
      title: 'ספר',
      categoryId: 7,
      filePath: '/books/ספר.txt',
      source: BookSource.user,
    );
    final textBookBloc = _TestTextBookBloc(
      TextBookLoaded(
        book: book,
        showLeftPane: false,
        content: content,
        fontSize: 18,
        showSplitView: false,
        showPageShapeView: false,
        activeCommentators: const [],
        commentatorGroups: const [],
        availableCommentators: const [],
        links: const [],
        visibleLinks: const [],
        linksByLine: const {},
        tableOfContents: const [],
        removeNikud: false,
        visibleIndices: const [0, 1, 2, 3],
        selectedIndex: 1,
        selectedIndices: const {1},
        searchText: '',
        continuousReadingMode: continuous,
      ),
    );
    final personalNotesBloc = StubPersonalNotesBloc(
      const PersonalNotesState.initial(),
    );
    final settingsBloc = StubSettingsBloc(SettingsState.initial());
    final tab = TextBookTab(book: book, index: 0);
    addTearDown(textBookBloc.close);
    addTearDown(personalNotesBloc.close);
    addTearDown(settingsBloc.close);
    addTearDown(tab.dispose);

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('he', 'IL'),
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: const [Locale('he', 'IL')],
        home: MultiBlocProvider(
          providers: [
            BlocProvider<TextBookBloc>.value(value: textBookBloc),
            BlocProvider<PersonalNotesBloc>.value(
              value: personalNotesBloc,
            ),
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
          ],
          child: Scaffold(
            body: CombinedView(
              data: content,
              openBookCallback: (_) {},
              openLeftPaneTab: (_, {searchText}) {},
              textSize: 18,
              showCommentaryAsExpansionTiles: false,
              tab: tab,
              isPreviewMode: preview,
              onSelectedTextChanged: (text, _, _) =>
                  onSelectionChanged?.call(text),
            ),
          ),
        ),
      ),
    );
    // טעינת הכותרות קוראת את user_books.db — I/O אמיתי.
    for (var i = 0; i < 20; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
  }


  Uint8List docx(String body) {
    final xml = '<?xml version="1.0" encoding="UTF-8"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body>$body</w:body></w:document>';
    final b = utf8.encode(xml);
    final fx = utf8.encode('<?xml version="1.0" encoding="UTF-8"?><w:footnotes xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:footnote w:id="1"><w:p><w:r><w:t>גוף ההערה</w:t></w:r></w:p></w:footnote></w:footnotes>');
    final a = Archive()..addFile(ArchiveFile('word/document.xml', b.length, b))..addFile(ArchiveFile('word/footnotes.xml', fx.length, fx));
    return Uint8List.fromList(ZipEncoder().encode(a));
  }
  String run(String t, [String rpr = '']) => '<w:r><w:rPr>$rpr</w:rPr><w:t xml:space="preserve">$t</w:t></w:r>';
  String p(String runs, [String ppr = '']) => '<w:p><w:pPr>$ppr</w:pPr>$runs</w:p>';

  final cases = <String, String>{
    'footnote': p('${run('אחת ')}${run('מודגש', '<w:b/>')}<w:r><w:rPr><w:vertAlign w:val="superscript"/></w:rPr><w:footnoteReference w:id="1"/></w:r>${run(' שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}'),
    'heading-sel': p('${run('אחת ')}${run('מודגש', '<w:b/>')}${run(' שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}'),
    'plain': p('${run('אחת ')}${run('מודגש', '<w:b/>')}${run(' שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}'),
    'bidi-both': p('${run('אחת ')}${run('מודגש', '<w:b/><w:bCs/><w:rtl/>')}${run(' שתים ')}${run('אדום', '<w:color w:val="FF0000"/><w:rtl/>')}${run(' שלש')}', '<w:bidi/><w:jc w:val="both"/>'),
    'center': p('${run('אחת ')}${run('מודגש', '<w:b/>')}${run(' שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}', '<w:jc w:val="center"/>'),
    'br': p('${run('אחת ')}${run('מודגש', '<w:b/>')}<w:r><w:br/></w:r>${run('שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}'),
    'highlight': p('${run('אחת ')}${run('מודגש', '<w:highlight w:val="yellow"/>')}${run(' שתים ')}${run('אדום', '<w:u w:val="single"/>')}${run(' שלש')}'),
    'bookmark': '<w:p><w:bookmarkStart w:id="0" w:name="_Toc1"/>${run('אחת ')}${run('מודגש', '<w:b/>')}${run(' שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}<w:bookmarkEnd w:id="0"/></w:p>',
    'tab': p('${run('אחת ')}${run('מודגש', '<w:b/>')}<w:r><w:tab/></w:r>${run('שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}'),
    'nbsp': p('${run('אחת\u00a0')}${run('מודגש', '<w:b/>')}${run('\u00a0שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}'),
    'amp': p('${run('אחת &amp; ')}${run('מודגש', '<w:b/>')}${run(' שתים ')}${run('אדום', '<w:color w:val="FF0000"/>')}${run(' שלש')}'),
  };
  for (final entry in cases.entries) {
    testWidgets('probe ${entry.key}', (tester) async {
      final copied = <({String plainText, String htmlText})>[];
      debugSelectedTextCopyHandler = copied.add;
      addTearDown(() => debugSelectedTextCopyHandler = null);
      final text = convertDocumentBytesSync(docx(p(run('כותרת'), '<w:pStyle w:val="Heading2"/>') + entry.value + p(run('שורה אחרונה ') + run('נטוי', '<w:i/>'))), 'ספר', format: DocumentFormat.docx);
      final content = text.split('\n');
      print('${entry.key} LINES: ${content.join(' || ')}');
      String? selectedText;
      await pumpBook(tester, content: content, onSelectionChanged: (t) => selectedText = t);
      Rect wordRect(String word, {bool last = false}) {
        final paragraph = tester.allRenderObjects.whereType<RenderParagraph>().where((p) => p.text.toPlainText().contains(word)).first;
        final plain = paragraph.text.toPlainText();
        final offset = last ? plain.lastIndexOf(word) : plain.indexOf(word);
        final box = paragraph.getBoxesForSelection(TextSelection(baseOffset: offset, extentOffset: offset + word.length)).first.toRect();
        return Rect.fromPoints(paragraph.localToGlobal(box.topLeft), paragraph.localToGlobal(box.bottomRight));
      }
      Future<void> selectCopy(String a, String b) async {
        final from = wordRect(a);
        final to = wordRect(b);
        final gesture = await tester.startGesture(Offset(from.right - 1, from.center.dy), kind: PointerDeviceKind.mouse);
        await tester.pump();
        await gesture.moveTo(Offset(to.left + 1, to.center.dy));
        await tester.pump();
        await gesture.up();
        await tester.pump();
        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        await tester.runAsync(() => Future<void>.delayed(Duration.zero));
        await tester.pump();
        print('${entry.key} [$a..$b] sel=${jsonEncode(selectedText)}\n   html=${jsonEncode(copied.isEmpty ? null : copied.last.htmlText)}');
        await tester.tapAt(const Offset(5, 5));
        await tester.pump();
      }
      await selectCopy('מודגש', 'אדום');
      await selectCopy('אחת', 'שלש');
      await selectCopy('מודגש', 'נטוי');
      if (entry.key == 'heading-sel') await selectCopy('כותרת', 'אדום');
    });
  }
}
