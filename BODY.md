## #6261 — פתיחה איטית של בראשית בצורת הדף עם 108 מפרשים: מדידה

**תוצאה: לא שוחזר.** לא על `dev` ולא על הבנייה שהמדווח השתמש בה (`7d569ff01a57`). אין שינוי קוד.

### מה נמדד
- ספריית v41 הרשמית (`v41-20261126162443`, seforim.db 4,352,114,688 בתים), Linux, 4 ליבות, 15GB RAM. לפני כל ריצה `drop_caches`.
- `TextBookBloc` אמיתי עם `TextBookRepository` ו-`DbReadWorker` אמיתיים: בראשית (id 1), `showPageShapeView: true`, 108 מפרשים פעילים במפורש. ה-108 הם ספרי COMMENTARY/TARGUM עם הכי הרבה קישורים לבראשית, כלומר המקרה הכבד.
- `durationMs` נלקח מ-`RecentBookOpens`, אותו מדד שבדוח (24,501ms).
- הריצה היא JIT של `flutter test`, איטית מ-AOT, ולכן המספרים חסם עליון.

| | dev `7ebeda0f2` | בנייה של המדווח `7d569ff01a57` |
|---|---|---|
| פתיחה ראשונה (durationMs) | 272ms | 244ms |
| פתיחה שנייה | 14ms | 20ms |
| קישורי 108 המפרשים הגיעו (30,378) | 1,420ms / 636ms | 1,756ms / 894ms |
| טווח תוכן 0..180 | 2–76ms | 15ms |
| TOC | 4–70ms | 8ms |
| `fetchDefaults` | 1–9ms | 2ms |
| קישורים 0..355 ×108 (42,936) | 681–1,115ms | 1,088ms |
| קישורים 159..514 ×108 (33,389) | 518–649ms | 793ms |
| קישורים לכל הספר ×108 (142,533) | 2,416–2,608ms | 2,919ms |
| תוכן שממתין מאחורי שאילתת כל הספר | 2,339–2,546ms | 2,831ms |

### מסקנות
- הבנייה של המדווח מהירה באותם תנאים, ולכן אי אפשר לייחס את 24.5 השניות ל-#6661 (17023bc3b) או לשינוי קוד אחר בין 24.11 ל-dev. ההבדל הוא בסביבה: Windows, הדיסק, מאגר לא רשמי ממוזג (3,372 ספרים, `mergeIntoLibrary`), 11 תוספים, אחד מהם בפיתוח. את כל אלה אי אפשר לשחזר מכאן.
- תצפית שנמדדה: `DbReadWorker` הוא isolate יחיד שמטפל בבקשות לפי הסדר. בקשת תוכן שנכנסת מאחורי שאילתת קישורים כבדה ממתינה לה (2.5 שניות במקום עשרות מילישניות). בפתיחה עצמה הבלוק לא ממתין לשאילתה כזו, כי הקישורים נטענים אחרי ה-emit. לכן אין כאן ראיה שזו הסיבה ל-#6261.

### מה חסר כדי להתקדם
דוח חדש מבנייה עם #6630 מיד אחרי פתיחה איטית. צריך ממנו:
- `phase` ו-`phaseMs` של הפתיחה התקועה.
- רשומות `DbReadWorkerBusy`/`Unavailable`/`Suspended` באותה דקה.
- האם למאגר הממוזג יש קישורים או ברירות מחדל לבראשית.

Refs #6261

## בדיקות
- `test/measure_6261_test.dart` (רתמה מקומית, לא בדחיפה) על dev ועל `7d569ff01a57`: 1/1 עבר בכל ריצה, 4 ריצות על dev ואחת על הבנייה הישנה.
- `libzstandard_linux_plugin.so` סופק מ-libzstd של המערכת (ב-`flutter test` אין את ה-plugin).

<!-- SUITE -->

<details><summary>הרתמה (test/measure_6261_test.dart)</summary>

```dart
// מדידה מקומית ל-#6261 בלבד — לא לדחיפה.
import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/data_providers/database_library_provider.dart';
import 'package:otzaria/data/data_providers/db_read_worker.dart';
import 'package:otzaria/data/data_providers/file_system_data_provider.dart';
import 'package:otzaria/data/data_providers/sqlite_data_provider.dart';
import 'package:otzaria/data/repository/text_book_repository.dart';
import 'package:otzaria/book_common/utils/default_commentators.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/app_report/services/recent_book_opens.dart';
import 'dart:convert';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:path/path.dart' as path;
import 'package:sqlite3/sqlite3.dart' as sqlite3;

import 'test_helpers/memory_cache_provider.dart';

const dbPath = '/root/lib41/seforim.db';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('6261: פתיחת בראשית בצורת הדף עם 108 מפרשים על מסד v41', () async {
    final tempDir = await Directory.systemTemp.createTemp('m6261');
    await Settings.init(cacheProvider: MemoryCacheProvider());
    AppPaths.debugOverrideDataRootPath(path.join(tempDir.path, 'data'));
    await Settings.setValue<String>(
      SettingsRepository.keyDbEffectivePath,
      dbPath,
    );
    final sw = Stopwatch()..start();
    await SqliteDataProvider.instance.initialize();
    print('M init ${sw.elapsedMilliseconds}ms');

    final raw = sqlite3.sqlite3.open(dbPath, mode: sqlite3.OpenMode.readOnly);
    final targets = [
      for (final r in raw.select('''
        SELECT b.title, count(*) c FROM link l
        JOIN book b ON b.id = l.targetBookId
        JOIN connection_type ct ON ct.id = l.connectionTypeId
        WHERE l.sourceBookId = 1 AND ct.name IN ('COMMENTARY','TARGUM')
        GROUP BY b.title ORDER BY c DESC LIMIT 108'''))
        r['title'] as String,
    ];
    raw.dispose();
    print('M targets ${targets.length}');

    final repo = TextBookRepository(fileSystem: FileSystemData.instance);
    final book = TextBook(id: 1, title: 'בראשית', categoryId: 2);
    final provider = DatabaseLibraryProvider.instance;

    Future<T> timed<T>(String name, Future<T> Function() f) async {
      final s = Stopwatch()..start();
      final r = await f();
      print('M $name ${s.elapsedMilliseconds}ms');
      return r;
    }

    // 0. פתיחה אמיתית של הבלוק: צורת הדף, 108 מפרשים פעילים.
    for (final run in [1, 2]) {
      final bloc = TextBookBloc(
        repository: repo,
        initialState: TextBookInitial.named(
          TextBook(id: 1, title: 'בראשית', categoryId: 2),
          0,
          true,
          targets,
          splitedView: true,
          showPageShapeView: true,
          hasExplicitCommentators: true,
        ),
      );
      final s0 = Stopwatch()..start();
      int? loadedAt;
      int? linksAt;
      final sub = bloc.stream.listen((st) {
        if (st is TextBookLoaded) {
          loadedAt ??= s0.elapsedMilliseconds;
          if (linksAt == null && st.links.isNotEmpty) {
            linksAt = s0.elapsedMilliseconds;
            print('M bloc run$run links ${st.links.length} at $linksAt ms');
          }
        }
      });
      bloc.add(const LoadContent(fontSize: 25, showSplitView: true, removeNikud: false));
      while (linksAt == null && s0.elapsedMilliseconds < 60000) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      final st = bloc.state;
      print('M bloc run$run loaded at $loadedAt ms; state ${st.runtimeType} '
          'pageShape ${st is TextBookLoaded ? st.showPageShapeView : null} '
          'active ${st is TextBookLoaded ? st.activeCommentators.length : null}');
      print('M bloc run$run opens ${jsonEncode(RecentBookOpens.instance.collect())}');
      await sub.cancel();
      await bloc.close();
    }

    // 1. פתיחה: הטווח הראשון של התוכן, TOC (כמו בבלוק: 0..180).
    final range = await timed(
      'content[0..180] cold',
      () => repo.getBookContentRange(book, startLine: 0, endLine: 180),
    );
    print('M content lines ${range?.lines.length} total ${range?.totalLines}');
    final toc = await timed('toc', () => repo.getTableOfContents(book));
    print('M toc ${toc.length}');
    await timed('defaults (fetchDefaults, #6661)', () async {
      try {
        return await DefaultCommentators.fetchDefaults(book);
      } catch (e) {
        print('M defaults error $e');
        return null;
      }
    });
    await timed('availableCommentators', () => repo.getAvailableCommentators(book));

    // 2. קישורים ל-108 מפרשים בחלונות.
    for (final (s, e) in [(0, 355), (159, 514), (0, 1583)]) {
      final links = await timed(
        'links[$s..$e] x108',
        () => repo.getBookLinksInRange(
          book,
          startIndex: s,
          endIndex: e,
          targetBookTitles: targets,
        ),
      );
      print('M   -> ${links.length} links');
    }

    // 3. תור: תוכן שמבוקש מאחורי שאילתת קישורים כבדה (הספר כולו).
    final total = Stopwatch()..start();
    final linksF = repo.getBookLinksInRange(
      book,
      startIndex: 0,
      endIndex: 1583,
      targetBookTitles: targets,
    );
    final contentF = repo
        .getBookContentRange(book, startLine: 600, endLine: 900)
        .then((_) => print('M queued content done at ${total.elapsedMilliseconds}ms'));
    await Future.wait([linksF, contentF]);
    print('M queued links done at ${total.elapsedMilliseconds}ms');

    // 4. טקסט המפרשים לטורי צורת הדף (רש"י, רמב"ן, אונקלוס, אבן עזרא).
    for (final t in targets.take(6)) {
      final c = await timed('commentary text "$t" [0..300]', () async {
        final r = await provider.getBookTextRange(
          t,
          (await SqliteDataProvider.instance.repository!.getBookByTitle(t))
                  ?.categoryId ??
              0,
          'txt',
          startLine: 0,
          endLine: 300,
        );
        return r;
      });
      print('M   -> ${c?.lines.length}');
    }

    print('M DbReadWorker sent ${DbReadWorker.sentMessageCount}');
    await SqliteDataProvider.instance.dispose();
  }, timeout: const Timeout(Duration(minutes: 10)));
}
```

</details>
