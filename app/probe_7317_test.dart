// lib7317: alt structures of 3855/5966/7919 through the app's own path (sidebar: getAlternativeStructuresForBook,
// getAllAlternativeEntries, getLinksForAltTocEntry) + COMMENTARY links of the target line (TextBookRepository).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';

import 'test_helpers/memory_cache_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('probe 7317 alt structures', () async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
    await Settings.setValue<String>(SettingsRepository.keyDbEffectivePath, Platform.environment['PROBE_DB']!);
    await SqliteDataProvider.instance.initialize();
    final row = SqliteDataProvider.instance.repository!;
    final repo = TextBookRepository(fileSystem: FileSystemData.instance);
    final db = DatabaseLibraryProvider.instance;
    final out = File(Platform.environment['PROBE_OUT']!).openWrite();
    for (final id in Platform.environment['PROBE_BOOKS']!.split(',')) {
      final bookId = int.parse(id);
      final b = await row.getBook(bookId);
      final book = TextBook(id: bookId, title: b!.title, categoryId: b.categoryId, fileType: 'txt');
      final structs = await db.getAlternativeStructuresForBook(book);
      out.writeln('BOOK\t$bookId\t${b.title}\tstructures=${structs.length}');
      final marks = await db.getInlineSectionMarksByLineIndex(book.title, categoryId: book.categoryId, source: book.source);
      out.writeln('INLINE\t$bookId\tmarkers=${marks?.markers.length ?? 0}\theadings=${marks?.headings.length ?? 0}');
      for (final s in structs) {
        final entries = await db.getAllAlternativeEntries(s.id, source: book.source);
        final leaves = entries.where((e) => !e.hasChildren).toList();
        final parents = entries.where((e) => e.hasChildren).length;
        out.writeln('STRUCT\t$bookId\t${s.id}\t${s.key}\t${s.heTitle ?? s.title ?? ''}\tentries=${entries.length}\tparents=$parents\tleaves=${leaves.length}');
        if (!s.key.toLowerCase().contains('seif')) continue;
        final byId = {for (final e in entries) e.id: e};
        final n = int.parse(Platform.environment['PROBE_SAMPLE'] ?? '20');
        final step = leaves.isEmpty ? 1 : (leaves.length / n).ceil().clamp(1, 1 << 30);
        for (var i = 0; i < leaves.length; i += step) {
          final e = leaves[i];
          final parent = e.parentId == null ? null : byId[e.parentId];
          final links = await db.getLinksForAltTocEntry(s.id, e.id, source: book.source);
          if (links.isEmpty) { out.writeln('LEAF\t$bookId\t${parent?.text ?? ''}\t${e.text}\tNO-LINK'); continue; }
          final idx = links.first.index2; // 1-based
          final ls = await repo.getBookLinksInRange(book, startIndex: idx - 1, endIndex: idx);
          final srcs = ls.where((l) => l.index1 == idx)
              .map((l) => '${l.connectionType}:${l.baseProvenance}:${l.heRef}').toSet().join(' | ');
          final range = await repo.getBookContentRange(book, startLine: idx - 1, endLine: idx);
          final text = (range == null || range.lines.isEmpty) ? '' : range.lines.first.replaceAll('\n', ' ');
          out.writeln('LEAF\t$bookId\t${parent?.text ?? ''}\t${e.text}\tline=$idx\t$srcs\t${text.length > 80 ? text.substring(0, 80) : text}');
        }
      }
    }
    await out.close();
  }, timeout: const Timeout(Duration(hours: 1)));
}
