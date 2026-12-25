import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/db_read_worker.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/core/ui_snack.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'test_helpers/memory_cache_provider.dart';

// Scratch probe, never committed: call -> report form shown, real v44 DB.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('probe2', (tester) async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    const dbPath = '/home/user/realdb/seforim.db';
    await tester.runAsync(() async {
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, false);
      await Settings.setValue<String>(SettingsRepository.keyLibraryPath, '/home/user/realdb');
      await Settings.setValue<String>(SettingsRepository.keyLibraryFolderName, '');
      await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, dbPath);
      await SqliteDataProvider.instance.initialize();
    });
    final out = StringBuffer();
    late BuildContext context;
    await tester.pumpWidget(MaterialApp(
      navigatorKey: navigatorKey,
      home: Scaffold(body: Builder(builder: (ctx) {
        context = ctx;
        return const SizedBox();
      })),
    ));
    for (final (id, title, cat, mid) in const [
      (7414, 'מיקרופדיה תלמודית', 1161, 44091),
      (3819, 'כף החיים על שולחן ערוך אורח חיים', 680, 30007),
      (1, 'בראשית', 2, 792),
      (103, 'ברכות', 13, 1437),
    ]) {
      final line = (await tester.runAsync(
        () => DbReadWorker.lines(dbPath, id, mid, mid),
      ))!.first.content;
      final times = <int>[];
      for (var run = 0; run < 7; run++) {
        final book = TextBook(title: title, categoryId: cat);
        final sw = Stopwatch()..start();
        unawaited(ErrorReportHelper.showErrorReportDialog(
          context: context,
          selectedText: 'x',
          state: null,
          fontSize: 18,
          bookTitle: title,
          savedSelectedIndex: mid,
          reportContent: [line],
          reportLine: line,
          reportBook: book,
        ));
        var shown = false;
        for (var i = 0; i < 4000 && !shown; i++) {
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 1)));
          await tester.pump();
          shown = find.byType(RegularReportTab).evaluate().isNotEmpty;
        }
        times.add(sw.elapsedMilliseconds);
        if (!shown) out.writeln('NOT SHOWN $title');
        navigatorKey.currentState?.pop();
        for (var i = 0; i < 20; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
      }
      final sorted = [...times]..sort();
      out.writeln('$title\tmedian_ms ${sorted[3]}\truns $times');
    }
    File(Platform.environment['PROBE_OUT']!).writeAsStringSync(out.toString());
  }, timeout: const Timeout(Duration(minutes: 30)));
}
