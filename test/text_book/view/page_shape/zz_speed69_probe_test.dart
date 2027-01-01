import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph, SelectedContent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/services/target_line_links_service.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/book_common/models/commentator_group.dart';
import 'package:otzaria/book_common/utils/link_anchor_markers.dart';
import 'package:otzaria/services/commentary_service.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/tabbed_commentary_panel.dart';
import 'package:otzaria/widgets/misc/app_context_menu.dart';
import 'package:otzaria/widgets/misc/app_popup_menu.dart'
    show AppContextMenuEntry;

import 'package:flutter/services.dart';
import '../../../qa_probe/menu_probe.dart';
import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';

/// תפריט ההקשר של צורת הדף — הפריטים שהיו חסרים בה מול "מפרשים בצד":
/// תת-תפריט "מפרשים" על הטקסט הראשי, ותתי-התפריטים של קטע היעד בלחיצה
/// ימנית על טור מפרש.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });

  tearDown(() => TargetLineLinksService.resetInstanceForTesting());

  Future<void> pumpViewer(
    WidgetTester tester, {
    required Widget viewer,
    required TextBookBloc textBookBloc,
  }) async {
    await tester.binding.setSurfaceSize(const Size(900, 700));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final personalNotesBloc = StubPersonalNotesBloc(
      const PersonalNotesState.initial(),
    );
    final settingsBloc = StubSettingsBloc(SettingsState.initial());
    addTearDown(() async {
      await personalNotesBloc.close();
      await settingsBloc.close();
    });

    await tester.pumpWidget(
      MaterialApp(
        home: MultiBlocProvider(
          providers: [
            BlocProvider<TextBookBloc>.value(value: textBookBloc),
            BlocProvider<PersonalNotesBloc>.value(value: personalNotesBloc),
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
          ],
          child: Scaffold(body: viewer),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openContextMenu(WidgetTester tester, {int lineIndex = 0}) async {
    final gesture = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
      buttons: kSecondaryButton,
    );
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);

    final center = tester.getCenter(
      find.byType(AppContextMenuRegion).at(lineIndex),
    );
    await gesture.moveTo(center);
    await gesture.down(center);
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
  }

  for (final isMain in [true, false])
  testWidgets('probe page shape right click main=$isMain', (tester) async {
    final lines = [for (var i = 0; i < 80; i++) 'שורה $i אמר רבי יוחנן הלכה כרבי מאיר ועוד מילים'];
    final bloc = _RecordingTextBookBloc(_loadedState(content: lines));
    addTearDown(bloc.close);
    await pumpViewer(
      tester,
      textBookBloc: bloc,
      viewer: SimpleTextViewer(
        content: lines,
        fontSize: 18,
        openBookCallback: (_) {},
        isMainText: isMain,
        bookTitle: isMain ? null : 'רש"י',
      ),
    );
    final p = MenuProbe();
    for (var round = 0; round < 2; round++) {
      final gesture = await tester.createGesture(
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryButton,
      );
      await gesture.addPointer(location: Offset.zero);
      final center = tester.getTopLeft(find.byType(SimpleTextViewer)) + const Offset(300, 120);
      await gesture.moveTo(center);
      await tester.pump();
      debugSpeed69 = true;
      p.start();
      await gesture.down(center);
      debugSpeed69 = false;
      await tester.pump();
      p.stop('ps-down main=$isMain r$round');
      p.start();
      await gesture.up();
      await tester.pumpAndSettle();
      p.stop('ps-settle main=$isMain r$round');
      debugSpeed69 = true;
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      await gesture.removePointer();
      debugSpeed69 = false;
    }
  });
}

/// קישורי-מפרש לכל אחת מ-[lines] השורות, כדי שהמפרשים ייחשבו "על הפסקה".
Map<int, List<Link>> _commentaryLinks(
  List<String> commentators, {
  int lines = 1,
}) => {
  for (var line = 1; line <= lines; line++)
    line: [
      for (final title in commentators)
        Link(
          heRef: '',
          index1: line,
          path2: 'מפרשים/$title.txt',
          index2: 1,
          connectionType: 'commentary',
        ),
    ],
};

TextBookLoaded _loadedState({
  List<String> content = const ['שורה א'],
  List<String> availableCommentators = const [],
  List<String> activeCommentators = const [],
  List<CommentatorGroup> commentatorGroups = const [],
  Map<int, List<Link>> linksByLine = const {},
}) => TextBookLoaded(
  book: TextBook(title: 'ספר בדיקה'),
  showLeftPane: false,
  content: content,
  fontSize: 18,
  showSplitView: false,
  showPageShapeView: true,
  activeCommentators: activeCommentators,
  commentatorGroups: commentatorGroups,
  availableCommentators: availableCommentators,
  links: const [],
  visibleLinks: const [],
  linksByLine: linksByLine,
  tableOfContents: const [],
  removeNikud: false,
  visibleIndices: const [0],
  selectedIndex: 0,
  searchText: '',
);

class _RecordingTextBookBloc extends Bloc<TextBookEvent, TextBookState>
    implements TextBookBloc {
  _RecordingTextBookBloc(
    super.initialState, {
    Future<List<Link>> Function()? loadLinks,
  }) : repository = _TestTextBookRepository(
         initialState is TextBookLoaded
             ? initialState.availableCommentators
             : const [],
         loadLinks: loadLinks,
       ) {
    on<TextBookEvent>((event, emit) => received.add(event));
  }

  final List<TextBookEvent> received = [];

  @override
  final TextBookRepository repository;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _TestTextBookRepository implements TextBookRepository {
  _TestTextBookRepository(this.commentators, {this.loadLinks});

  final List<String> commentators;
  final Future<List<Link>> Function()? loadLinks;
  final List<({int startIndex, int endIndex})> requestedRanges = [];

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async {
    requestedRanges.add((startIndex: startIndex, endIndex: endIndex));
    final loader = loadLinks;
    if (loader != null) return loader();
    return [
      for (final title in commentators)
        Link(
          heRef: '',
          index1: startIndex + 1,
          path2: title,
          index2: 1,
          connectionType: 'commentary',
        ),
    ];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
