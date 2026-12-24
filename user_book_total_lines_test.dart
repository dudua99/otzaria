// LOCAL harness for qa-btn-nav (never committed): a personal book stored in the DB
// keeps book.totalLines == its line rows after import and re-import.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/migration/generator/generator.dart';
import 'package:otzaria/migration/models/category.dart';
import 'package:path/path.dart' as p;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('totalLines == line rows after import, re-import (longer/shorter)', () async {
    final dir = await Directory.systemTemp.createTemp('qa-btn-nav-');
    final database = MyDatabase.withPath(p.join(dir.path, 'user_books.db'));
    final repo = SeforimRepository(database);
    await repo.ensureInitialized();
    final cat = await repo.insertCategory(
      const Category(title: 'אישי', parentId: null, level: 0),
    );
    final gen = DatabaseGenerator(repo, onProgress: (_, _) {});
    final file = File(p.join(dir.path, 'ספר אישי.txt'));

    Future<void> check(String text) async {
      await file.writeAsString(text, flush: true);
      // a different mtime so the re-import is not skipped
      await file.setLastModified(DateTime.now().add(Duration(seconds: text.length)));
      await gen.createAndProcessBook(file.path, cat, insertContent: true);
      final book = (await repo.getBookByTitle('ספר אישי'))!;
      final rows = await repo.getLines(book.id, 0, 1 << 30);
      final expected = text.split('\n');
      stdout.writeln(
        'isFileBacked=${book.isFileBacked} totalLines=${book.totalLines} rows=${rows.length} fileLines=${expected.length}',
      );
      expect(book.isFileBacked, isFalse);
      expect(book.totalLines, rows.length);
      expect(rows.map((l) => l.content).toList(), expected);
    }

    await check('<h1>פרק א</h1>\nשורה\n\nשורה אחרי ריקה\n<h1>פרק ב</h1>\nסוף');
    await check([for (var i = 0; i < 1500; i++) 'שורה $i'].join('\n'));
    await check('<h1>קצר</h1>\nשורה אחת');
    database.close();
    await dir.delete(recursive: true);
  });
}
