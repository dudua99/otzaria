// PROBE for p24-reader — NOT for the PR. Copy to test/perf/ and run:
//   ln -sf /usr/lib/x86_64-linux-gnu/libzstd.so.1 /tmp/zlib/libzstandard_linux_plugin.so
//   LD_LIBRARY_PATH=/tmp/zlib P_BOOK=רות P_CAT=4 P_FROM=0 flutter test test/perf/p24_reader_probe_test.dart
// Needs the real library DB v44 at /tmp/db/seforim.db (release v44-20261218123905,
// seforim-schema7.db.zst.part-000 + part-001, cat + zstd -d).
import 'dart:async';
import 'dart:io';

import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';

import '../test_helpers/memory_cache_provider.dart';

class _Counting extends TextBookRepository {
  _Counting() : super(fileSystem: FileSystemData.instance);
  final calls = <String, int>{};
  final ranges = <String>[];
  void _c(String k) => calls[k] = (calls[k] ?? 0) + 1;

  @override
  Future<String> getBookContent(TextBook book) {
    _c('content');
    return super.getBookContent(book);
  }

  @override
  Future<BookContentRange?> getBookContentRange(TextBook book,
      {required int startLine,
      required int endLine,
      int? maxChars,
      bool budgetFromEnd = false}) {
    _c('range');
    ranges.add('$startLine-$endLine${maxChars == null ? '' : ' budget'}');
    final sw = Stopwatch()..start();
    return super.getBookContentRange(book,
        startLine: startLine,
        endLine: endLine,
        maxChars: maxChars,
        budgetFromEnd: budgetFromEnd).whenComplete(() => ranges.add('  (${sw.elapsedMicroseconds ~/ 1000} ms)'));
  }

  @override
  Future<List<Link>> getBookLinksInRange(TextBook book,
      {required int startIndex,
      required int endIndex,
      Iterable<String>? targetBookTitles}) {
    _c('links');
    return super.getBookLinksInRange(book,
        startIndex: startIndex,
        endIndex: endIndex,
        targetBookTitles: targetBookTitles);
  }

  @override
  Future<List<TocEntry>> getTableOfContents(TextBook book) {
    _c('toc');
    return super.getTableOfContents(book);
  }
}

Future<void> _quiet(Stream s, {int ms = 1500}) async {
  var last = DateTime.now();
  final sub = s.listen((_) => last = DateTime.now());
  final start = DateTime.now();
  while (DateTime.now().difference(last).inMilliseconds < ms &&
      DateTime.now().difference(start).inSeconds < 60) {
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
  await sub.cancel();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final title = Platform.environment['P_BOOK'] ?? 'בראשית';
  final cat = int.parse(Platform.environment['P_CAT'] ?? '2');

  test('probe $title', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(
        Directory.systemTemp.createTempSync('p24-').path);
    await Settings.setValue<String>(
        SettingsRepository.keyDbEffectivePath, Platform.environment['P_DB']!);
    await SqliteDataProvider.instance.initialize();
    for (var run = 1; run <= 1; run++) {
      print('RUN $run');
      // התוכנה מציירת פריימים; החימום ממתין ל-endOfFrame.
      final frames = Timer.periodic(const Duration(milliseconds: 16), (_) {
        SchedulerBinding.instance
          ..handleBeginFrame(null)
          ..handleDrawFrame();
      });
      final repo = _Counting();
      final bloc = TextBookBloc(
        repository: repo,
        initialState: TextBookInitial.named(
            TextBook(title: title, categoryId: cat), int.parse(Platform.environment['P_FROM'] ?? '0'), false, const []),
      );
      var emits = 0;
      bloc.stream.listen((_) => emits++);
      bloc.add(const LoadContent(
          fontSize: 20, showSplitView: false, removeNikud: false));
      await bloc.stream.firstWhere((s) => s is TextBookLoaded);
      final f0 = int.parse(Platform.environment['P_FROM'] ?? '0');
      bloc.add(UpdateVisibleIndecies([for (var j = 0; j < 8; j++) f0 + j]));
      if (Platform.environment['P_NOQUIET'] == null) await _quiet(bloc.stream);
      final st = bloc.state as TextBookLoaded;
      print('OPEN emits=$emits calls=${repo.calls} lines=${st.content.length} ranges=${repo.ranges.join(' ')}');
      print('VERSION ${st.contentVersion}');

      emits = 0;
      repo.calls.clear();
      repo.ranges.clear();
      final total = st.content.length;
      final from = int.parse(Platform.environment['P_FROM'] ?? '0');
      final span = (total - 8 - from).clamp(1, 400);
      for (var i = 1; i <= 200; i++) {
        final k = i % (2 * span);
        final top = from + (k <= span ? k : 2 * span - k);
        bloc.add(UpdateVisibleIndecies([for (var j = 0; j < 8; j++) top + j]));
        await Future<void>.delayed(const Duration(milliseconds: 16));
      }
      await _quiet(bloc.stream);
      print('SCROLL 200 steps emits=$emits calls=${repo.calls} ranges=${repo.ranges.join(' ')}');

      emits = 0;
      repo.calls.clear();
      for (var i = 0; i < 5; i++) {
        bloc.add(const SetTabVisibility(false));
        await Future<void>.delayed(const Duration(milliseconds: 100));
        bloc.add(const SetTabVisibility(true));
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      await _quiet(bloc.stream);
      print('TABSWITCH x5 emits=$emits calls=${repo.calls}');
      frames.cancel();
      await bloc.close();
    }
  }, timeout: const Timeout(Duration(minutes: 10)));
}
