import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_common/models/commentator_group.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_event.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/personal_notes/widgets/inline_note_editor.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/data_providers/file_system_library_provider.dart';
import 'package:otzaria/text_book/view/combined_view/combined_book_screen.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/text_book/view/selection/selected_text_copy.dart';
import 'package:otzaria/text_display/text_display_exports.dart';
import 'package:otzaria/utils/text/text_highlight_range.dart';

import '../../../reports/reporting_test_pump.dart';
import '../../../helpers/report_source_library.dart';
import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/reading_toc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';

const _lines = ['פסקה ראשונה', 'פסקה שניה', 'פסקה שלישית'];


void main() {
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  for (final continuous in [false, true]) {
   for (final range in <TextHighlightRange?>[null, const TextHighlightRange(startLine: 1, endLine: 1, startOffset: 5, endOffset: 9)]) {
    testWidgets('right-click on a highlighted paragraph shows the menu: '
        '$continuous $range', (tester) async {
      await _pumpView(
        tester,
        continuous: continuous,
        highlightText: 'שניה',
        permanentHighlightLine: 1,
        highlightRange: range,
        selectedIndex: 1,
      );
      await tester.tapAt(
        _textBox(tester, 'שניה').center,
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryMouseButton,
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('הערה'), findsOneWidget);
    });
   }
  }
}


const _reportLines = ['פסקה ראשונה', 'אמר רבי יוחנן הלכה', 'פסקה שלישית'];

final _hiddenInCopy = TextDisplayPolicy.empty.merged(
  TextDisplayBookClass.general,
  const TextDisplaySlot(
    target: TextTarget.body,
    view: TextView.regular,
    channel: TextChannel.copy,
  ),
  const TextDisplayPatch(
    anchorMarkers: MarkVisibility.hide,
    nikud: MarkVisibility.hide,
  ),
);

Future<void> _finishBookReport(
  WidgetTester tester,
  TabbedReportDialog dialog,
) async {
  final report = find.byType(TabbedReportDialog);
  final draft = dialog.draft!;
  final closed = draft.stream.drain<void>();
  final leave = find.byKey(const ValueKey('book-report-save-draft'));
  await tester.ensureVisible(leave);
  await tester.tap(leave);
  await finishReportDialog(tester, dialog: report, reporting: closed);
  expect(draft.isClosed, isTrue);
  expect(SqliteDataProvider.instance.debugIsInitializing, isFalse);
}

Future<void> _pressCtrlC(WidgetTester tester) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  await tester.pump();
}

final _anchorLink = Link(
  heRef: 'מפרש בדיקה א, ב',
  index1: 2,
  path2: 'מפרש בדיקה',
  index2: 1,
  connectionType: 'commentary',
  anchorStart: 7,
  anchorLabel: 'ב',
);

class _Fixture {
  final _PersonalNotesBloc notesBloc;
  String? selectedText;
  int? selectedLine;

  _Fixture(this.notesBloc);
}

Future<_Fixture> _pumpView(
  WidgetTester tester, {
  required bool continuous,
  int? selectedIndex,
  List<String> data = _lines,
  TextBook? book,
  Map<int, List<Link>>? linksByLine,
  TextDisplayPolicy? displayPolicy,
  String highlightText = '',
  int? permanentHighlightLine,
  TextHighlightRange? highlightRange,
}) async {
  book ??= TextBook(title: 'ספר בדיקה');
  final bloc = _TextBookBloc(
    _loadedState(
      book: book,
      availableCommentators: const [],
      selectedIndex: selectedIndex,
      continuous: continuous,
      data: data,
      linksByLine: linksByLine,
      displayPolicy: displayPolicy,
      highlightText: highlightText,
      permanentHighlightLine: permanentHighlightLine,
      highlightRange: highlightRange,
    ),
  );
  final settingsBloc = StubSettingsBloc(SettingsState.initial());
  final notesBloc = _PersonalNotesBloc(const PersonalNotesState.initial());
  final fixture = _Fixture(notesBloc);
  final tab = TextBookTab(book: book, index: 0);
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 20));
    tab.dispose();
    await bloc.close();
    await settingsBloc.close();
    await notesBloc.close();
  });

  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('he', 'IL'),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('he', 'IL')],
      home: MultiBlocProvider(
        providers: [
          BlocProvider<TextBookBloc>.value(value: bloc),
          BlocProvider<PersonalNotesBloc>.value(value: notesBloc),
          BlocProvider<SettingsBloc>.value(value: settingsBloc),
        ],
        child: Scaffold(
          body: CombinedView(
            data: data,
            openBookCallback: (_) {},
            openLeftPaneTab: (_, {searchText}) {},
            textSize: 18,
            showCommentaryAsExpansionTiles: true,
            onOpenPersonalNotes: () {},
            isPersonalNotesTabActive: () => true,
            onSelectedTextChanged: (text, line, column) {
              fixture.selectedText = text;
              fixture.selectedLine = line;
            },
            tab: tab,
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  return fixture;
}

Rect _textBox(WidgetTester tester, String text) {
  final paragraph = tester.allRenderObjects
      .whereType<RenderParagraph>()
      .firstWhere((paragraph) => paragraph.text.toPlainText().contains(text));
  final offset = paragraph.text.toPlainText().indexOf(text);
  final box = paragraph
      .getBoxesForSelection(
        TextSelection(baseOffset: offset, extentOffset: offset + text.length),
      )
      .first
      .toRect();
  return Rect.fromPoints(
    paragraph.localToGlobal(box.topLeft),
    paragraph.localToGlobal(box.bottomRight),
  );
}

Future<void> _selectText(WidgetTester tester, String start, String end) async {
  final first = _textBox(tester, start);
  final last = _textBox(tester, end);
  final gesture = await tester.startGesture(
    Offset(first.right - 1, first.center.dy),
    kind: PointerDeviceKind.mouse,
  );
  await tester.pump();
  await gesture.moveTo(Offset(last.left + 1, last.center.dy));
  await tester.pump();
  await gesture.up();
  await tester.pump();
}

Future<StartCreatingPersonalNote> _openNote(
  WidgetTester tester,
  _Fixture fixture,
  Offset position,
) async {
  await tester.tapAt(
    position,
    kind: PointerDeviceKind.mouse,
    buttons: kSecondaryMouseButton,
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 150));
  expect(find.text('הערה'), findsOneWidget);
  await tester.tap(find.text('הערה'));
  await tester.runAsync(() => Future<void>.delayed(Duration.zero));
  await tester.pump();
  return fixture.notesBloc.received
      .whereType<StartCreatingPersonalNote>()
      .single;
}

TextBookLoaded _loadedState({
  required TextBook book,
  required List<String> availableCommentators,
  int? selectedIndex,
  required bool continuous,
  required List<String> data,
  Map<int, List<Link>>? linksByLine,
  TextDisplayPolicy? displayPolicy,
  String highlightText = '',
  int? permanentHighlightLine,
  TextHighlightRange? highlightRange,
}) {
  return TextBookLoaded(
    book: book,
    showLeftPane: false,
    content: data,
    fontSize: 18,
    showSplitView: false,
    showPageShapeView: false,
    activeCommentators: const [],
    commentatorGroups: [
      if (availableCommentators.isNotEmpty)
        CommentatorGroup(title: 'ראשונים', commentators: availableCommentators),
    ],
    availableCommentators: availableCommentators,
    links: const [],
    visibleLinks: const [],
    linksByLine:
        linksByLine ??
        {
          1: [
            for (final title in availableCommentators) _commentaryLink(title),
          ],
        },
    tableOfContents: headerToc(data),
    removeNikud: false,
    visibleIndices: List.generate(data.length, (index) => index),
    selectedIndex: selectedIndex,
    selectedIndices: selectedIndex == null ? const {} : {selectedIndex},
    continuousReadingMode: continuous,
    searchText: '',
    displayPolicy: displayPolicy,
    highlightText: highlightText,
    permanentHighlightLine: permanentHighlightLine,
    highlightRange: highlightRange,
  );
}

Link _commentaryLink(String title) => Link(
  heRef: '',
  index1: 1,
  path2: title,
  index2: 1,
  connectionType: 'commentary',
);

class _TextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _TextBookBloc(super.initialState) {
    on<TextBookEvent>((event, emit) {
      if (event is UpdateLinks && state is TextBookLoaded) {
        final links = event.links.cast<Link>();
        emit(
          (state as TextBookLoaded).copyWith(
            links: links,
            linksByLine: {1: links},
          ),
        );
      }
    });
  }

  @override
  late final TextBookRepository repository = _TextBookRepository(
    (state as TextBookLoaded).availableCommentators,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TextBookRepository implements TextBookRepository {
  _TextBookRepository(this.commentators);

  final List<String> commentators;

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async => [for (final title in commentators) _commentaryLink(title)];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PersonalNotesBloc extends Bloc<PersonalNotesEvent, PersonalNotesState>
    implements PersonalNotesBloc {
  _PersonalNotesBloc(super.initialState) {
    on<PersonalNotesEvent>((event, emit) => received.add(event));
  }

  final List<PersonalNotesEvent> received = [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
