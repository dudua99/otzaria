// ציון דף בכרך: "זוהר ח"א דף ב." (issue #7703).
//
// בספר הזהר הדפים יושבים במבנה החלופי "דפים" תחת הכרך והפרשה
// ("כרך א" → "הקדמה" → "דף ב."), והמספור מתחיל מחדש בכל כרך. ציון מקובל
// מוסר את הכרך כ"ח"א" / "חלק א". המילים שלפני "דף" נבדקו כטוקנים בכל סדר,
// ולכן "חלק א" לא נמצא כלל (בכותרת כתוב "כרך"), ו"כרך א דף ב." התאים גם
// ל"כרך ב ... דף ב." (ה-"א" בא מסימן העמוד).

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:otzaria/migration/models/category.dart';
import 'package:otzaria/utils/text/ref_key.dart';
import 'package:path/path.dart' as path;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late MyDatabase database;
  late SeforimRepository repository;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('alt-toc-volume-daf-');
    database = MyDatabase.withPath(path.join(tempDir.path, 'test.db'));
    repository = SeforimRepository(database);
    await repository.ensureInitialized();
  });

  tearDown(() async {
    database.close();
    if (await tempDir.exists()) await tempDir.delete(recursive: true);
  });

  /// "ספר הזהר" כמו בספרייה: כרך → פרשה → דף, והדפים מתחילים מחדש בכל כרך.
  Future<int> buildZohar() async {
    final catId = await repository.insertCategory(
      const Category(title: 'זהר', parentId: null, level: 0),
    );
    final bookId = await repository.insertExternalContentBook(
      categoryId: catId,
      title: 'ספר הזהר',
      filePath: '/tmp/zohar.txt',
      fileType: 'txt',
      fileSize: 0,
      lastModified: 0,
      isPersonal: false,
    );
    final db = await database.database;
    db.execute(
      "INSERT INTO alt_toc_structure (bookId, key, title, heTitle) "
      "VALUES (?, 'Daf', 'Daf', 'דפים')",
      [bookId],
    );
    final structureId = db.lastInsertRowId;
    Future<int> entry(String text, int level, int? parentId) async {
      db.execute('INSERT OR IGNORE INTO tocText (text) VALUES (?)', [text]);
      final textId =
          db.select('SELECT id FROM tocText WHERE text = ?', [text]).first['id']
              as int;
      db.execute(
        'INSERT INTO alt_toc_entry (structureId, parentId, textId, level) '
        'VALUES (?, ?, ?, ?)',
        [structureId, parentId, textId, level],
      );
      return db.lastInsertRowId;
    }

    for (final (volume, parasha) in [
      ('כרך א', 'הקדמה'),
      ('כרך ב', 'שמות'),
      ('כרך ג', 'ויקרא'),
    ]) {
      final v = await entry(volume, 0, null);
      final p = await entry(parasha, 1, v);
      for (final daf in ['דף א.', 'דף א:', 'דף ב.', 'דף ב:']) {
        await entry(daf, 2, p);
      }
    }
    return bookId;
  }

  Future<List<String>> refs(int bookId, List<String> tokens) async => [
    for (final r in await repository.getAltTocEntriesForReference(
      bookId,
      'ספר הזהר',
      queryTokens: tokens,
    ))
      r['reference'] as String,
  ];

  test('"כרך א דף ב." מגיע רק לדף בכרך הראשון', () async {
    final bookId = await buildZohar();
    expect(await refs(bookId, ['כרך', 'א', 'דף', 'ב', 'א']), [
      'כרך א הקדמה דף ב.',
    ]);
    expect(await refs(bookId, ['כרך', 'ג', 'דף', 'ב']), [
      'כרך ג ויקרא דף ב.',
      'כרך ג ויקרא דף ב:',
    ]);
  });

  test('"חלק א" שקול ל"כרך א" שבכותרת', () async {
    final bookId = await buildZohar();
    expect(await refs(bookId, ['חלק', 'ב', 'דף', 'א', 'ב']), [
      'כרך ב שמות דף א:',
    ]);
  });

  test('"ח"ג ב." — כרך וציון דף בלי המילה "דף"', () async {
    final bookId = await buildZohar();
    expect(await refs(bookId, ['חלק', 'ג', 'ב', 'א']), [
      'כרך ג ויקרא דף ב.',
    ]);
  });

  test('פרשה לפני "דף" עדיין נבדקת בנתיב', () async {
    final bookId = await buildZohar();
    expect(await refs(bookId, ['שמות', 'דף', 'ב', 'א']), [
      'כרך ב שמות דף ב.',
    ]);
    expect(await refs(bookId, ['כרך', 'א', 'שמות', 'דף', 'ב', 'א']), isEmpty);
  });

  test('ר"ת "ח"א" בשאילתה הוא "חלק א"', () {
    expect(
      expandQueryLocatorAbbreviations('זוהר ח"א דף ב.'),
      'זוהר חלק א דף ב.',
    );
    expect(
      expandQueryLocatorAbbreviations('זהר ח״ג קנב.'),
      'זהר חלק ג קנב.',
    );
    // מילה ראשונה, או מילה שאינה ר"ת של מספר — ללא שינוי.
    for (final query in ['ח"א דף ב', 'זוהר חי"ם', 'זוהר חא דף ב']) {
      expect(expandQueryLocatorAbbreviations(query), query, reason: query);
    }
  });
}
