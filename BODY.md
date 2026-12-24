# ביצוע: רשימת המפרשים בפתיחת ספר קוראת את קישורי הספר בלבד (פי 150)

## מה המשתמש עושה
פותח ספר. ברקע נטענת רשימת המפרשים של הספר (כמה קישורים יש לכל מפרש), וממנה נבחרים המפרשים שמוצגים. השאילתה רצה ב-worker של המסד.

## מה היה איטי
בספרייה v44 אין ל-`idx_link_type` שורה ב-`sqlite_stat1` (לשאר האינדקסים של `link` יש). לכן SQLite העריך שהאינדקס הזה סלקטיבי, ועבר על **כל** קישורי המפרשים בספרייה, ורק אחר כך סינן את הקישורים של הספר הפתוח: כ-350ms בכל פתיחת ספר, גם בספר בלי מפרשים אחד. בזמן הזה ה-worker תפוס, וקריאות אחרות ממתינות.

## מה שונה
`selectCommentatorsByBook` ב-`LinkQueries.sq`: `JOIN connection_type` הפך ל-`CROSS JOIN connection_type`. כך קישורי הספר נקראים ראשונים (`idx_link_source_book`), וסוג הקישור נבדק עליהם. זו אותה טכניקה שכבר משמשת את שאילתות טווח השורות (`_lineRangeQuery` ב-`link_dao.dart`).
שורה אחת ושורת הערה. אין שינוי בקוד Dart.

## למה שום דבר אחר לא משתנה
אותה שאילתה ואותם תנאים; רק סדר הצירוף נקבע. התוצאה (כולל הסדר) זהה בבית-בבית ב-210 ספרים. בכל סוגי המסדים שהאפליקציה יוצרת יש `idx_link_source_book` (`Database.sq`).

## מספרים
SQLite של האפליקציה, מסד v44, אותו מצב פתיחה כמו ה-worker, חציון של 5 הרצות לכל ספר:

| | dev | אחרי |
|---|---|---|
| 210 ספרים (סכום החציונים) | 71,104ms | 479ms |
| ספר רגיל | כ-340ms | 0–3ms |
| בראשית | 369ms | 85ms |
| ברכות | 351ms | 29ms |
| משנה תורה, הלכות שבת | 347ms | 10ms |
| שולחן ערוך, אורח חיים (הכי הרבה קישורים בספרייה) | 389ms | 98ms |

אף ספר לא נעשה איטי יותר (היחס הגרוע ביותר: 0.25).

Refs #1692

## בדיקות
- `test/migration/commentators_for_reference_test.dart`: בדיקה חדשה. היא מעתיקה לקובץ הבדיקה את `sqlite_stat1` של v44, תופסת את ה-SQL שה-DAO מריץ בפועל, ודורשת שקישורי הספר ייקראו ב-`idx_link_source_book`. ב-dev היא נכשלת (`SEARCH l USING INDEX idx_link_type`). אחרי התיקון: 19/19 בקובץ.
- `flutter test -j 4 test/migration test/data_providers`: ‏1,010 עברו, 3 נכשלו. אותן 3 נכשלות גם ב-dev בסביבה הזו, כי הן תלויות בהרשאות קובץ והבדיקה רצה כ-root.

<!-- SUITE -->

---

## (לא לגוף ה-PR) מדידה: test/tmp_cbb_test.dart (לא נכנס לענף)
```dart
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/migration/database/daos/database.dart';
import 'package:otzaria/migration/database/repository/seforim_repository.dart';
import 'package:sqlite3/sqlite3.dart' as s3;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final path = Platform.environment['SQLT_DB'];
  test('commentatorsByBook timing', () async {
    final database = MyDatabase.withPath(path!, readOnly: true, official: true);
    final repo = SeforimRepository(database);
    await repo.ensureInitialized();
    final db = await database.database;
    final ids = [for (final r in db.select('SELECT id FROM book ORDER BY id')) r['id'] as int];
    final sample = <int>[1, 103, 104, 308, 382];
    for (var i = 0; i < ids.length; i += ids.length ~/ 200) {
      sample.add(ids[i]);
    }
    var stmts = 0;
    var steps = <String>[];
    db.trace = s3.SqliteTraceCallback((e) {
      if (e is s3.SqliteTraceStatement) {
        stmts++;
        steps.add(e.sql ?? '');
      }
      return 0;
    }, statement: true);
    await database.linkDao.selectCommentatorsByBook(1);
    db.trace = null;
    final plan = db.select('EXPLAIN QUERY PLAN ${steps.first}', [1]).map((r) => r['detail']).join(' | ');
    final out = StringBuffer()..writeln('stmts=$stmts plan=$plan');
    final sw = Stopwatch();
    var total = 0.0;
    for (final id in sample) {
      final times = <int>[];
      late List<Map<String, dynamic>> rows;
      for (var r = 0; r < 5; r++) {
        sw..reset()..start();
        rows = await database.linkDao.selectCommentatorsByBook(id);
        times.add(sw.elapsedMicroseconds);
      }
      times.sort();
      total += times[2] / 1000;
      out.writeln('$id\t${(times[2] / 1000).toStringAsFixed(1)}\t${jsonEncode(rows)}');
    }
    out.writeln('TOTAL\t${total.toStringAsFixed(1)}\t${sample.length}');
    File(Platform.environment['SQLT_OUT']!).writeAsStringSync(out.toString());
  }, skip: path == null, timeout: const Timeout.factor(20));
}
```
