// lib7315: print the text of given book lines via the app's path.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';

import 'test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('probe 7315 text', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, Platform.environment['PROBE_DB']!);
    await SqliteDataProvider.instance.initialize();
    final row = SqliteDataProvider.instance.repository!;
    final repo = TextBookRepository(fileSystem: FileSystemData.instance);
    final out = File(Platform.environment['PROBE_OUT']!).openWrite();
    for (final spec in File(Platform.environment['PROBE_LINES']!).readAsLinesSync()) {
      if (spec.trim().isEmpty) continue;
      final p = spec.split('\t');
      final bookId = int.parse(p[0]);
      final idx = int.parse(p[1]);
      final b = await row.getBook(bookId);
      final book = TextBook(id: bookId, title: b!.title, categoryId: b.categoryId, fileType: 'txt');
      final range = await repo.getBookContentRange(book, startLine: idx, endLine: idx + 1);
      final text = range!.lines.isEmpty ? '' : range.lines.first;
      out.writeln('$spec\t${text.replaceAll('\n', ' ')}');
    }
    await out.close();
  });
}
