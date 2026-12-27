import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';

import '../../test_helpers/memory_cache_provider.dart';

const _totalLines = 6000;

/// מסד מדומה שסופר קריאות, ושורות שנקראו כבר קודם.
class _CountingRepository extends TextBookRepository {
  _CountingRepository() : super(fileSystem: FileSystemData.instance);

  final _served = <int>{};
  int requests = 0;
  int rereadLines = 0;
  Duration delay = Duration.zero;

  @override
  Future<BookContentRange?> getBookContentRange(
    TextBook book, {
    required int startLine,
    required int endLine,
    int? maxChars,
    bool budgetFromEnd = false,
  }) async {
    requests++;
    await Future<void>.delayed(delay);
    final start = startLine.clamp(0, _totalLines - 1);
    final end = endLine.clamp(start, _totalLines - 1);
    for (var i = start; i <= end; i++) {
      if (!_served.add(i)) rereadLines++;
    }
    return BookContentRange(
      startLine: start,
      endLine: end,
      totalLines: _totalLines,
      lines: [for (var i = start; i <= end; i++) 'שורה $i'],
    );
  }

  @override
  Future<List<TocEntry>> getTableOfContents(TextBook book) async => const [];
}

List<int> _visible(int first) => [for (var i = first; i < first + 8; i++) i];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dataRoot;
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  setUp(() {
    dataRoot = Directory.systemTemp.createTempSync('qa-scroll-');
    AppPaths.debugOverrideDataRootPath(dataRoot.path);
  });
  tearDown(() {
    AppPaths.debugOverrideDataRootPath(null);
    if (dataRoot.existsSync()) dataRoot.deleteSync(recursive: true);
  });

  Future<void> run(String name, int start, int step, int frames, int delayMs, bool warm) async {
    final repository = _CountingRepository();
    final bloc = TextBookBloc(
      repository: repository,
      initialState: TextBookInitial.named(TextBook(title: 'ספר ארוך'), start, false, const []),
    );
    bloc.add(SetTabVisibility(true, allowBackgroundWarming: warm));
    bloc.add(const LoadContent(fontSize: 20, showSplitView: false, removeNikud: false, loadCommentators: false));
    await bloc.stream.firstWhere((s) => s is TextBookLoaded).timeout(const Duration(seconds: 10));
    await Future<void>.delayed(const Duration(milliseconds: 200));
    repository.delay = Duration(milliseconds: delayMs);
    final r0 = repository.requests;
    var badFrames = 0, missing = 0, states = 0;
    final sub = bloc.stream.listen((_) => states++);
    var first = start;
    for (var f = 0; f < frames; f++) {
      first = (first + step).clamp(0, _totalLines - 8);
      bloc.add(UpdateVisibleIndecies(_visible(first)));
      await Future<void>.delayed(const Duration(milliseconds: 16));
      final s = bloc.state as TextBookLoaded;
      final miss = _visible(first).where((l) => !s.isContentLineLoaded(l)).length;
      if (miss > 0) badFrames++;
      missing += miss;
    }
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final s = bloc.state as TextBookLoaded;
    final finalMiss = _visible(first).where((l) => !s.isContentLineLoaded(l)).length;
    await sub.cancel();
    // ignore: avoid_print
    print('QA $name: requests=${repository.requests - r0} badFrames=$badFrames missingLineFrames=$missing finalMissing=$finalMiss states=$states');
    await bloc.close();
  }

  test('qa scroll', () async {
    for (final warm in [false, true]) {
      for (final d in [5, 40, 150]) {
        for (final step in [1, 3, -1, -3, 8, -8]) {
          await run('warm=$warm delay=${d}ms step=$step', 3000, step, 120, d, warm);
        }
      }
    }
  }, timeout: const Timeout(Duration(minutes: 10)));
}
