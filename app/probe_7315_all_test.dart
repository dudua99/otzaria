// lib7315: declaredSectionSourceForLine over every line of the given books, via the app's own path.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/link_types.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/text_book/utils/section_source_links.dart';

import 'test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('probe 7315 all lines', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, Platform.environment['PROBE_DB']!);
    await SqliteDataProvider.instance.initialize();
    final row = SqliteDataProvider.instance.repository!;
    final repo = TextBookRepository(fileSystem: FileSystemData.instance);
    final out = File(Platform.environment['PROBE_OUT']!).openWrite();
    out.writeln('bookId\tlineIndex\tmarker\tdeclaredCount\tresolved');
    for (final id in Platform.environment['PROBE_BOOKS']!.split(',')) {
      final bookId = int.parse(id);
      final b = await row.getBook(bookId);
      final book = TextBook(id: bookId, title: b!.title, categoryId: b.categoryId, fileType: 'txt');
      final total = b.totalLines;
      final links = await repo.getBookLinksInRange(book, startIndex: 0, endIndex: total + 1);
      final byLine = <int, List<Link>>{};
      for (final l in links) {
        (byLine[l.index1] ??= []).add(l);
      }
      final marks = await DatabaseLibraryProvider.instance
          .getInlineSectionMarksByLineIndex(book.title, categoryId: book.categoryId, source: book.source);
      final markers = marks?.markers ?? const <int, String>{};
      for (var idx = 0; idx < total; idx++) {
        final ls = byLine[idx + 1];
        final decl = (ls ?? const <Link>[])
            .where((l) => LinkTypes.isVirtualSource(l.connectionType) && l.baseProvenance == 2)
            .map((l) => l.contentIdentityKey)
            .toSet();
        if (decl.isEmpty && markers[idx] == null) continue;
        final r = declaredSectionSourceForLine(ls);
        out.writeln('$bookId\t$idx\t${markers[idx] ?? ''}\t${decl.length}\t${r == null ? '' : '${r.path2}#${r.index2}'}');
      }
    }
    await out.close();
  }, timeout: const Timeout(Duration(hours: 2)));
}
