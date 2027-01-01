// סריקה מחדש של תיקייה אישית עברה על כל עץ התיקייה פעמיים: פעם אחת
// לחיפוש קובצי ספרים (_findNewFiles), ומיד אחר כך שוב לחיפוש הקבצים
// הנלווים (כותרות, גרסאות, קישורים) ב-UserSidecarSync.applyForFolder.
// בתיקייה של אלפי קבצים במאות תיקיות, ובמיוחד בכונן רשת, זו עבודה כפולה.

import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/migration/sync/file_sync_service.dart';
import 'package:otzaria/settings/services/custom_folders/custom_folder.dart';
import 'package:path/path.dart' as p;

/// סופר כמה פעמים נסרק עץ התיקייה [root] כולו.
final class _WalkCounter extends IOOverrides {
  _WalkCounter(this.root);

  final String root;
  int walks = 0;

  @override
  Directory createDirectory(String path) =>
      _CountingDirectory(super.createDirectory(path), this);
}

class _CountingDirectory implements Directory {
  _CountingDirectory(this._inner, this._counter);

  final Directory _inner;
  final _WalkCounter _counter;

  @override
  String get path => _inner.path;

  @override
  Future<bool> exists() => _inner.exists();

  @override
  bool existsSync() => _inner.existsSync();

  @override
  Stream<FileSystemEntity> list({
    bool recursive = false,
    bool followLinks = true,
  }) {
    if (recursive && p.equals(_inner.path, _counter.root)) _counter.walks++;
    return _inner.list(recursive: recursive, followLinks: followLinks);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late Directory booksDir;
  late MyDatabase userDb;
  late MyDatabase officialDb;
  late SeforimRepository user;
  late List<CustomFolder> folders;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('otzaria-single-walk-');
    booksDir = Directory(p.join(tempDir.path, 'ספרים'))..createSync();
    for (var f = 0; f < 3; f++) {
      final dir = Directory(p.join(booksDir.path, 'תיקייה $f'))..createSync();
      for (var i = 0; i < 2; i++) {
        File(
          p.join(dir.path, 'ספר $f-$i.txt'),
        ).writeAsStringSync('פתיחה\nפרק ראשון\nפרק שני');
      }
    }
    userDb = MyDatabase.withPath(p.join(tempDir.path, 'user_books.db'));
    officialDb = MyDatabase.withPath(p.join(tempDir.path, 'official.db'));
    user = SeforimRepository(userDb);
    await user.ensureInitialized();
    await SeforimRepository(officialDb).ensureInitialized();
    folders = [
      CustomFolder(
        path: booksDir.path,
        addToDatabase: false,
        addedAt: DateTime(2027),
      ),
    ];
  });

  tearDown(() async {
    userDb.close();
    officialDb.close();
    try {
      await tempDir.delete(recursive: true);
    } on FileSystemException {
      // נעילת קובץ ב-Windows אינה מעניינה של הבדיקה.
    }
  });

  Future<FileSyncResult> sync() => FileSyncService.createForWorker(
    SeforimRepository(officialDb),
    userBooksRepository: user,
  ).syncCustomFoldersWithInputs(customFolders: folders, attachedLibraries: []);

  Future<List<String>> headings(String title) async {
    final raw = await userDb.database;
    return [
      for (final row in raw.select(
        'SELECT e.text FROM user_alt_toc_entry e '
        'JOIN user_alt_toc_structure s ON s.id = e.structureId '
        'JOIN book b ON b.id = s.bookId WHERE b.title = ? ORDER BY e.id',
        [title],
      ))
        row['text'] as String,
    ];
  }

  test('סריקה מחדש עוברת על עץ התיקייה פעם אחת בלבד', () async {
    expect((await sync()).addedBooks, 6);

    final counter = _WalkCounter(booksDir.path);
    final result = await IOOverrides.runWithIOOverrides(sync, counter);

    expect(result.errors, isEmpty);
    expect(result.skippedFiles, 6);
    expect(counter.walks, 1);
  });

  test('קובץ כותרות שנוסף לתת-תיקייה נקלט בסריקה מחדש', () async {
    await sync();
    File(
      p.join(booksDir.path, 'תיקייה 1', 'ספר 1-0.כותרות.csv'),
    ).writeAsStringSync('כותרת,שורה\nסימן א,2\n');

    final counter = _WalkCounter(booksDir.path);
    final result = await IOOverrides.runWithIOOverrides(sync, counter);

    expect(result.errors, isEmpty);
    expect(await headings('ספר 1-0'), ['סימן א']);
  });

  test('קובץ כותרות שנמחק מהתיקייה מסיר את הכותרות', () async {
    final sidecar = File(
      p.join(booksDir.path, 'תיקייה 2', 'ספר 2-1.כותרות.csv'),
    )..writeAsStringSync('כותרת,שורה\nסימן א,2\n');
    await sync();
    expect(await headings('ספר 2-1'), ['סימן א']);

    sidecar.deleteSync();
    final result = await IOOverrides.runWithIOOverrides(
      sync,
      _WalkCounter(booksDir.path),
    );

    expect(result.errors, isEmpty);
    expect(await headings('ספר 2-1'), isEmpty);
  });
}
