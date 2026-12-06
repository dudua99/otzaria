import 'dart:io';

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

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';

const _content = [
  '6. <u>של"ה</u> (פר\' וישב ד"ה ויבא) – "החילוק בין מוציא דיבה למביא דיבה, מוציא דיבה הוא המוציא דיבת שקר, והמביא ומגלה דיבה שהיא אמת".',
  '7. <u>אברבנאל</u> (בראשית פרק ל"ז השאלה הה\') – "ואם היתה הדבה כוזבת איך אמר ויבא יוסף היה ראוי שיאמר ויוצא יוסף כי הוא היה מוציא הדבה מעצמו ויקשה גם כן איך יעקב היה אוהב אותו בהיותו מלשין כוזב ומוציא דבה הוא כסיל והיה לו ליסרו עליו גם שהיה יעקב עובר על היותו מקבל לשון הרע".',
  '8. <u>כלי יקר</u> (פר\' וישב פרק ל"ז פסוק ב\') – "שאמרו המפרשים שלשון <b>הוצאת שייך בדבה של שקר כמ"ש ומוציא דבה הוא כסיל</b> ... ולשון הבאה שייך בדבר שהוא אמת".',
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
        visibleIndices: const [0],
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

  for (final continuous in [false, true]) {
    for (final up in [false, true]) {
      testWidgets(
        'בחירה על כמה שורות ממוספרות כוללת את המספר של כל שורה (#6769) continuous=$continuous up=$up',
        (tester) async {
          final copied = <({String plainText, String htmlText})>[];
          debugSelectedTextCopyHandler = copied.add;
          addTearDown(() => debugSelectedTextCopyHandler = null);
          String? selectedText;
          await pumpBook(
            tester,
            continuous: continuous,
            onSelectionChanged: (text) => selectedText = text,
          );
          Rect wordRect(String word) {
            final paragraph = tester.allRenderObjects
                .whereType<RenderParagraph>()
                .firstWhere((p) => p.text.toPlainText().contains(word));
            final plain = paragraph.text.toPlainText();
            final offset = plain.indexOf(word);
            final box = paragraph
                .getBoxesForSelection(
                  TextSelection(
                    baseOffset: offset,
                    extentOffset: offset + word.length,
                  ),
                )
                .first
                .toRect();
            return Rect.fromPoints(
              paragraph.localToGlobal(box.topLeft),
              paragraph.localToGlobal(box.bottomRight),
            );
          }

          // מתחילים מימין ל-"6." (תחילת השורה ב-RTL) ומסיימים בתוך שורה 8.
          final from = wordRect('6.');
          final to = wordRect('יקר');
          final a = Offset(from.right + 2, from.center.dy);
          final b = Offset(to.left + 1, to.center.dy);
          final gesture = await tester.startGesture(
            up ? b : a,
            kind: PointerDeviceKind.mouse,
          );
          await tester.pump();
          await gesture.moveTo(up ? a : b);
          await tester.pump();
          await gesture.up();
          await tester.pump();
          debugPrint(
            'SELECTED c=$continuous up=$up: ${selectedText?.length} ${selectedText?.substring(0, 12)}',
          );
          for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
          final t = p.text.toPlainText();
          if (!RegExp(r'^[678]\. ').hasMatch(t)) continue;
          final boxes = [
            for (final sel in p.selections) ...p.getBoxesForSelection(sel),
          ];
          final numBox = p.getBoxesForSelection(
            const TextSelection(baseOffset: 0, extentOffset: 2),
          );
          debugPrint('PARA ${t.substring(0, 2)} len=${t.length} sel=${p.selections} '
              'num=${numBox.map((b) => b.toRect()).toList()} '
              'hl=${boxes.map((b) => b.toRect()).take(3).toList()}');
        }
        expect(selectedText, contains('6.'));
          expect(selectedText, contains('7. אברבנאל'));
          expect(selectedText, contains('8. כלי'));

          await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
          await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
          await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
          await tester.runAsync(() => Future<void>.delayed(Duration.zero));
          await tester.pump();
          expect(copied.single.plainText, contains('7. אברבנאל'));
          expect(copied.single.plainText, contains('8. כלי'));
        },
      );
    }
  }
}
