// QA probe (not for the PR): time from LoadContent to the first TextBookLoaded
// (= first text on screen) with the real library v44.
import 'dart:async';
import 'dart:io';

import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';

import '../test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('qa open probe', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(
        Directory.systemTemp.createTempSync('qa-open-').path);
    await Settings.setValue<String>(
        SettingsRepository.keyDbEffectivePath, Platform.environment['P_DB']!);
    await SqliteDataProvider.instance.initialize();
    final frames = Timer.periodic(const Duration(milliseconds: 16), (_) {
      SchedulerBinding.instance
        ..handleBeginFrame(null)
        ..handleDrawFrame();
    });
    const cases = [
      ('משנה ברורה', 703, 9000),
      ('שולחן ערוך, אורח חיים', 61, 2500),
      ('בראשית', 2, 800),
      ('ברכות', 13, 1500),
      ('משנה ברורה', 703, 0),
    ];
    final reps = int.parse(Platform.environment['P_REPS'] ?? '7');
    for (var r = 0; r < reps; r++) {
      for (final (title, cat, from) in cases) {
        final repo = TextBookRepository(fileSystem: FileSystemData.instance);
        final bloc = TextBookBloc(
          repository: repo,
          initialState: TextBookInitial.named(
              TextBook(title: title, categoryId: cat), from, false, const []),
        );
        bloc.add(const SetTabVisibility(true, allowBackgroundWarming: false));
        final sw = Stopwatch()..start();
        bloc.add(const LoadContent(
            fontSize: 20, showSplitView: false, removeNikud: false, loadCommentators: false));
        await bloc.stream.firstWhere((s) => s is TextBookLoaded);
        final ms = sw.elapsedMicroseconds / 1000;
        // ignore: avoid_print
        print('QAOPEN\t$r\t$title@$from\t${ms.toStringAsFixed(1)}');
        await Future<void>.delayed(const Duration(milliseconds: 300));
        await bloc.close();
      }
    }
    frames.cancel();
  }, timeout: const Timeout(Duration(minutes: 20)));
}
