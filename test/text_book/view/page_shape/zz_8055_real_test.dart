import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/book_protection/models/book_protection.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/book_composite_key.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/library_provider.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_bloc.dart';
import 'package:otzaria/personal_notes/bloc/personal_notes_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_state.dart';
import 'package:otzaria/tabs/models/tab_page_shape_layout.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/models/book_notes.dart';
import 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart';
import 'package:otzaria/text_book/view/page_shape/simple_text_viewer.dart';
import 'package:otzaria/text_book/view/page_shape/utils/commentary_sync_helper.dart';

import '../../../test_helpers/memory_cache_provider.dart';
import '../../../test_helpers/stub_navigation_bloc.dart';
import '../../../test_helpers/stub_personal_notes_bloc.dart';
import '../../../test_helpers/stub_settings_bloc.dart';
import '../../../test_helpers/stub_tabs_bloc.dart';


final _fx = jsonDecode(File(Platform.environment['EH_FIXTURE']!).readAsStringSync()) as Map<String, dynamic>;
final _texts = (_fx['texts'] as Map<String, dynamic>).map((k, v) => MapEntry(k, (v as List).cast<String>()));
const _mainTitle = 'שולחן ערוך, אבן העזר';
const _left = 'חלקת מחוקק';
const _right = 'בית שמואל';
const _bottom = 'באר הגולה על שולחן ערוך אבן העזר';
const _all = [_left, _right, _bottom];
List<String> _lines(String title) => _texts[title]!;
final _content = _texts[_mainTitle]!;
final _links = [
  for (final l in (_fx['links'] as List))
    Link(heRef: '', index1: (l[0] as int) + 1, path2: '${l[1]}.txt', index2: (l[2] as int) + 1,
      connectionType: LinkTypes.commentary, targetCategoryId: 1, targetFileType: 'txt'),
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => Settings.init(cacheProvider: MemoryCacheProvider()));

  testWidgets('8055 real data: every column follows the main text', (tester) async {
    final root = Directory.systemTemp.createTempSync('8055-');
    AppPaths.debugOverrideDataRootPath(root.path);
    addTearDown(() async {
      AppPaths.debugOverrideDataRootPath(null);
      LibraryProviderManager.instance.resetForTesting();
      await root.delete(recursive: true);
    });
    LibraryProviderManager.instance.resetForTesting();
    final (bloc, tab) = await _pumpPageShape(tester);
    await _pumpUntil(tester, () => _commentaryViewer().evaluate().length == 3);
    expect(_commentaryViewer(), findsNWidgets(3));
    final main = find.byWidgetPredicate((w) => w is SimpleTextViewer && w.isMainText);
    for (final name in _all) {
      final f = find.byWidgetPredicate((w) => w is SimpleTextViewer && w.bookTitle == name && !w.isMainText);
      // ignore: avoid_print
      print('RECT $name ${tester.getRect(f)}');
    }
    // ignore: avoid_print
    print('RECT main ${tester.getRect(main)}');
    final failures = <String>[];
    Future<void> check(String label) async {
      final reference = tab.lines.lineCrossingViewport(1 / 3)!;
      final st = bloc.state as TextBookLoaded;
      final row = StringBuffer('$label ref=$reference sel=${st.selectedIndex}');
      for (final name in _all) {
        final expected = CommentarySyncIndex(_links.where((l) => l.path2 == '$name.txt'))
            .targetIndexFor(CommentarySyncHelper.getLogicalIndex(st.selectedIndex ?? reference, _content));
        final viewer = tester.widgetList<SimpleTextViewer>(_commentaryViewer()).where((w) => w.bookTitle == name).firstOrNull;
        if (viewer == null) { row.write(' | $name exp=$expected NO-VIEWER empty=${find.text('אין $name בקטע זה').evaluate().length}'); continue; }
        final positions = viewer.positionsListener!.itemPositions.value
            .where((p) => p.itemLeadingEdge < 1 && p.itemTrailingEdge > 0).map((p) => p.index).toList()..sort();
        final ok = expected == null || positions.contains(expected);
        row.write(' | $name exp=$expected vis=${positions.isEmpty ? '-' : '${positions.first}..${positions.last}'}${ok ? '' : ' MISS'}');
        if (!ok) failures.add('$label $name exp=$expected vis=$positions');
      }
      // ignore: avoid_print
      print('$row noCommentaryTexts=${find.textContaining('אין פירוש').evaluate().length}');
    }
    for (final target in [1500, 1640, 1700, 1800, 1900, 2000, 2100, 2200, 2300]) {
      unawaited(tab.lines.jumpToLine(target));
      await tester.pump(const Duration(milliseconds: 450));
      for (var i = 0; i < 10; i++) { await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30))); await tester.pump(const Duration(milliseconds: 100)); }
      await check('jump$target');
    }
    for (var step = 0; step < int.parse(Platform.environment['EH_STEPS'] ?? '40'); step++) {
      await tester.drag(main, const Offset(0, -400));
      await tester.pump(const Duration(milliseconds: 450));
      await tester.pumpAndSettle();
      final reference = tab.lines.lineCrossingViewport(1 / 3)!;
      final row = StringBuffer('step=$step ref=$reference');
      for (final name in _all) {
        final expected = CommentarySyncIndex(_links.where((l) => l.path2 == '$name.txt'))
            .targetIndexFor(CommentarySyncHelper.getLogicalIndex(reference, _content));
        final positions = tester.widgetList<SimpleTextViewer>(_commentaryViewer())
            .firstWhere((w) => w.bookTitle == name).positionsListener!.itemPositions.value
            .where((p) => p.itemLeadingEdge < 1 && p.itemTrailingEdge > 0).map((p) => p.index).toList()..sort();
        final ok = expected == null || positions.contains(expected);
        row.write(' | $name exp=$expected vis=${positions.isEmpty ? '-' : '${positions.first}..${positions.last}'}${ok ? '' : ' MISS'}');
        if (!ok) failures.add('step $step $name ref=$reference exp=$expected vis=$positions');
      }
      // ignore: avoid_print
      print(row);
    }
    expect(failures, isEmpty);
  });
}

Finder _commentaryViewer() => find.byWidgetPredicate(
  (widget) => widget is SimpleTextViewer && !widget.isMainText,
);

Future<(TextBookBloc, TextBookTab)> _pumpPageShape(
  WidgetTester tester,
) async {
  tester.view.physicalSize = const Size(1920, 1020);
  tester.view.devicePixelRatio = 1.25;
  addTearDown(tester.view.reset);

  final provider = _FakeCommentaryProvider();
  LibraryProviderManager.instance.seedMappingsForTesting(
    mapping: {
      for (final title in _all)
        BookCompositeKey.create(title: title, categoryId: 1, fileType: 'txt'):
            provider,
    },
    providers: [provider],
  );

  final book = TextBook(title: _mainTitle);
  final tab = TextBookTab(book: book, index: 0, showPageShapeView: true);
  tab.pageShapeLayout.setOverride(
    PageShapeTabLayout(
      commentators: const {'left': _left, 'right': _right, 'bottom': _bottom},
      visibility: const {'bottomRight': false},
    ),
  );
  final bloc = TextBookBloc(
    initialState: TextBookInitial.named(
      book,
      0,
      false,
      _all,
      showPageShapeView: true,
    ),
    repository: _TextBookRepository(),
    readingPosition: tab.lines.position,
    pageShapeLayout: tab.pageShapeLayout,
    protectionLoader: (_) async => BookProtection.none,
    bookNotesLoader: (_) async => BookNotes.empty,
    quickPreviewLoader: (
      _,
      _, {
      categoryId,
      fileType,
      preferSource = BookSource.official,
    }) async => null,
  );
  final settings = StubSettingsBloc(SettingsState.initial());
  final notes = StubPersonalNotesBloc(const PersonalNotesState.initial());
  final tabs = StubTabsBloc(TabsState(tabs: [tab], currentTabIndex: 0));
  final navigation = StubNavigationBloc(
    const NavigationState(currentScreen: Screen.reading),
  );
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await bloc.close();
    await settings.close();
    await notes.close();
    await tabs.close();
    await navigation.close();
    tab.dispose();
  });

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider<TextBookBloc>.value(value: bloc),
        BlocProvider<SettingsBloc>.value(value: settings),
        BlocProvider<PersonalNotesBloc>.value(value: notes),
        BlocProvider<TabsBloc>.value(value: tabs),
        BlocProvider<NavigationBloc>.value(value: navigation),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: PageShapeScreen(
            openBookCallback: (_) {},
            tab: tab,
          ),
        ),
      ),
    ),
  );
  bloc.add(
    const LoadContent(
      fontSize: 18,
      showSplitView: false,
      removeNikud: false,
      loadCommentators: false,
    ),
  );
  await _pumpUntil(tester, () => bloc.state is TextBookLoaded);
  expect(bloc.state, isA<TextBookLoaded>());
  bloc.add(const UpdateAvailableCommentators(_all, []));
  return (bloc, tab);
}

/// טעינת טור מפרש עוברת דרך Isolate.run, ולכן ממתינים בזמן אמת עד לתנאי.
Future<void> _pumpUntil(WidgetTester tester, bool Function() done) async {
  for (var i = 0; i < 400 && !done(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
}

class _TextBookRepository extends TextBookRepository {
  _TextBookRepository() : super(fileSystem: FileSystemData.instance);

  @override
  Future<String> getBookContent(TextBook book) async => _content.join('\n');

  @override
  Future<BookContentRange?> getBookContentRange(
    TextBook book, {
    required int startLine,
    required int endLine,
    int? maxChars,
    bool budgetFromEnd = false,
  }) async => null;

  @override
  Future<bool> supportsContinuousReadingMode(TextBook book) async => false;

  @override
  Future<List<TocEntry>> getTableOfContents(TextBook book) async => const [];

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async => _links;
}

class _FakeCommentaryProvider extends Fake implements LibraryProvider {
  @override
  String get displayName => 'Fake';

  @override
  bool get isInitialized => true;

  @override
  int get priority => 0;

  @override
  String get providerId => 'fake';

  @override
  Future<List<Link>> getAllLinksForBook(
    String title,
    int categoryId,
    String fileType,
  ) async => const [];

  @override
  Future<Set<String>> getAvailableBookTitles() async => {
    for (final t in _all) '$t|1|txt',
  };

  @override
  Future<String?> getBookText(
    String title,
    int categoryId,
    String fileType, {
    BookSource preferSource = BookSource.official,
  }) async => _lines(title).join('\n');

  @override
  Future<List<TocEntry>?> getBookToc(
    String title,
    int categoryId,
    String fileType, {
    BookSource preferSource = BookSource.official,
  }) async => const [];

  @override
  Future<String> getLinkContent(Link link) async => '';

  @override
  Future<bool> hasBook(String title, int categoryId, String fileType) async =>
      true;

  @override
  Future<void> initialize() async {}
}
