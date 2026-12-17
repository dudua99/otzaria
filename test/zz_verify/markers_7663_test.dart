import 'dart:io';

import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/settings/services/per_book_settings_service.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_display/text_display_exports.dart';

import '../test_helpers/memory_cache_provider.dart';

class _FakeTextBookRepository extends TextBookRepository {
  _FakeTextBookRepository() : super(fileSystem: FileSystemData.instance);

  @override
  Future<BookContentRange?> getBookContentRange(
    TextBook book, {
    required int startLine,
    required int endLine,
    int? maxChars,
    bool budgetFromEnd = false,
  }) async => const BookContentRange(
    startLine: 0,
    endLine: 0,
    totalLines: 1,
    lines: ['שורה'],
  );

  @override
  Future<List<TocEntry>> getTableOfContents(TextBook book) async => const [];

  @override
  Future<({List<CommentatorInfo> commentators, Set<String> rare})>
  getCommentatorsDetailed(
    TextBook book,
  ) async => (
    commentators: [
      for (final title in const ['רש"י', 'רמב"ן'])
        CommentatorInfo(title: title),
    ],
    rare: const <String>{},
  );

  @override
  Future<Map<String, BookSource>> getExternalCommentatorSources(
    TextBook book,
  ) async => const {};

  @override
  Future<List<Link>> getBookLinksInRange(
    TextBook book, {
    required int startIndex,
    required int endIndex,
    Iterable<String>? targetBookTitles,
  }) async => const [];
}

TextBookLoaded _seed(TextBook book, {List<String> active = const []}) {
  return TextBookLoaded(
    book: book,
    content: const ['שורה'],
    fontSize: 20,
    showLeftPane: true,
    showSplitView: false,
    activeCommentators: active,
    commentatorGroups: const [],
    availableCommentators: const ['רש"י', 'רמב"ן'],
    links: const [],
    linksByLine: const {},
    tableOfContents: const [],
    removeNikud: false,
    visibleIndices: const [0],
    searchText: '',
  );
}

// אימות #7663: האם כיבוי ציוני המפרשים בספר נזכר בפתיחה הבאה.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory tempDataRoot;
  late TextBook book;

  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  setUp(() async {
    tempDataRoot = await Directory.systemTemp.createTemp('markers_7663_');
    AppPaths.debugOverrideDataRootPath(tempDataRoot.path);
    book = TextBook(title: 'משנה בדיקה');
  });
  tearDown(() async {
    await PerBookSettings.settle();
    AppPaths.debugOverrideDataRootPath(null);
    await Settings.setValue<bool>(
      SettingsRepository.keyEnablePerBookSettings,
      false,
    );
    if (await tempDataRoot.exists()) await tempDataRoot.delete(recursive: true);
  });

  Future<bool> turnOffThenReopen({
    required bool perBook,
    required bool pageShape,
  }) async {
    await Settings.setValue<bool>(
      SettingsRepository.keyEnablePerBookSettings,
      perBook,
    );
    var bloc = TextBookBloc(
      repository: _FakeTextBookRepository(),
      initialState: TextBookInitial.named(book, 0, true, const []),
    );
    bloc.emit(_seed(book).copyWith(showPageShapeView: pageShape));
    bloc.add(
      ApplyDisplayPatch(
        target: TextTarget.body,
        patch: const TextDisplayPatch(anchorMarkers: MarkVisibility.hide),
        persistToBook: perBook,
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(
      (bloc.state as TextBookLoaded).bodyDisplayProfile.showAnchorMarkers,
      isFalse,
    );
    await PerBookSettings.settle();
    await bloc.close();

    bloc = TextBookBloc(
      repository: _FakeTextBookRepository(),
      initialState: TextBookInitial.named(book, 0, true, const []),
    );
    final loaded = bloc.stream.firstWhere((s) => s is TextBookLoaded);
    bloc.add(
      const LoadContent(
        fontSize: 20,
        showSplitView: false,
        removeNikud: false,
        loadCommentators: false,
      ),
    );
    final s =
        await loaded.timeout(const Duration(seconds: 5)) as TextBookLoaded;
    final shown = s.bodyDisplayProfile.showAnchorMarkers;
    await bloc.close();
    return shown;
  }

  test('per-book ON, regular view: reopen keeps markers off', () async {
    expect(await turnOffThenReopen(perBook: true, pageShape: false), isFalse);
  });
  test('per-book OFF (default): reopen shows markers again (tab-only, same as nikud)', () async {
    expect(await turnOffThenReopen(perBook: false, pageShape: false), isTrue);
  });
}
