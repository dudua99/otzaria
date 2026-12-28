## test/library_update, test/attached_libraries/update, test/migration

## מה השתנה
נקראו במלואם 14 קבצי בדיקה של הספרייה, עדכון הספרייה מהכונן, המסדים המצורפים ותוכן העניינים של המסד (כ-330 בדיקות). כל בדיקה הושוותה לבדיקות האחרות של אותו קוד.
- 4 קבצים השתנו, רק בתיקיית test.
- 2 בדיקות הוסרו (כפילויות).
- 1 אוחדה לתוך בדיקה אחרת עם אותו קלט, והטענה היחידה שהייתה רק בה עברה לבדיקה שנשארה.
- 1 חוזקה.
- כל שאר הבדיקות נשארו כמו שהן.

לכל הסרה הוכחה: שינוי של שורה אחת בקוד (בעותק נפרד), ולפחות בדיקה אחת שנשארה נכשלת עליו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | f3d287944 | `library_update/mirror/library_mirror_update_coordinator_test.dart:277` "אין source_released כשהריצה לא דיווחה על שחרור" | `LibraryMirrorUpdateCoordinator` (`library_mirror_update_coordinator.dart:140`). נוצר ב-`navigation/view/main_window_screen.dart:1894` | אותו קלט (`deltaPlan` עם `FakeLibraryUpdateService`, בלי דיווח שחרור). היא בודקת רק `isNot(contains('source_released'))` | `:252` "עדכון הוחל: started ואז completed" בודקת שרשימת התוצאות היא בדיוק `['started', 'completed']`, ולכן נכשלת גם על `source_released` מיותר | הוסרה, כפילות. מוטציה: הוסר התנאי `state.sourceReleased` ב-`onState`. `:252` ועוד 7 בדיקות בקובץ נכשלות |
| 2 | 02e5da137 | `library_update/library_update_bloc_mirror_test.dart:202` "started: true כשאין ריצה" | `LibraryUpdateBloc._onStartMirror` (`library_update_bloc.dart:301`). האירוע `StartLibraryMirrorUpdate` נשלח מ-`library_mirror_update_coordinator.dart:103` | אותו מצב (בלי ריצה פעילה, ברירות המחדל של `build`), ובודקת רק `startMirror` → `true` | `:113` "ריצת מראה רצה במצב לא מקוון ובעדכונים כבויים" בודקת `expect(await startMirror(bloc), isTrue)` וגם את תוצאת הריצה | הוסרה, כפילות. מוטציה: `event.started.complete(false)`. `:113`, `:232` ו-15 בדיקות של המתאם והנלווים נכשלות |
| 3 | 75d0c327b | `attached_libraries/update/official_attached_library_test.dart:880` "a manifest with a bad signature is not a publication" | `AttachedLibraryUpdateService.checkOfficialOffers` (`attached_library_update_service.dart:658`). קוראים: `attached_libraries_bloc.dart:235`, `:256`, `settings/dialogs/library_setup_dialog.dart:261` | אותו קלט (מניפסט שנחתם במפתח אחר, ואז `checkOfficialOffers`) כמו `:411`. היא בדקה רק `isA<AttachedUpdateFailed>`, ו-`:411` בודקת את המצב המדויק `AttachedUpdateFailed(badSignature)` | `:411` "a manifest with a bad signature is rejected" | אוחדה: `expect(svc.publishedOfficial(), isEmpty)` עבר אל `:411`, ו-`:880` נמחקה. מוטציה: `_rememberOfficialPublication` לפני `_verify`. הבדיקה המאוחדת נכשלת |
| 4 | 7e8cc8e35 | `migration/seforim_repository_toc_cache_test.dart:425` "ירידה לרמה 2 כשרמה 1 לא מכילה את הטוקן" | `SeforimRepository._searchTocHierarchically` (`seforim_repository.dart:3037`) דרך `getTocEntriesForReference`. קוראים: `find_ref/repository/find_ref_repository.dart:2816`, `:3250`, `find_ref_db_isolate.dart:1203`, `:1509`, `user_content_import/services/user_link_ref_resolver.dart:56` | ההערה בבדיקה אומרת ששני הפסוקים של פרק א תואמים, אבל היא בדקה רק `results.length >= 1` ואת הרמה | אין | חוזקה: עכשיו היא בודקת את שתי ההפניות ואת סדרן. מוטציה: `.take(1)` על `directChildren`, כלומר ירידה לילד הראשון בלבד. הבדיקה הישנה עוברת והחדשה נכשלת |

## בדיקות
- אחרי מיזוג `dev` 6e2933a3e (28.12): `library/view/category_preview_panel_test.dart` ו-`library/view/library_multi_select_open_test.dart` נמחקו ב-`dev` יחד עם מסך הספרייה הישן (הספרייה היא עכשיו חלונית צד), ולכן שלוש ההסרות שהיו בהם ירדו מהענף ומהטבלה. ארבעת הקבצים שנשארו בענף רצו שוב על ראש הענף: 156 עברו, 0 נכשלו. המספרים שלמטה הם מההרצה לפני המיזוג (על f742cba60), וכוללים גם את `test/library/view`.
- הרצה של כל התיקיות של הקבצים ששונו (`test/library/view`, `test/library_update`, `test/attached_libraries/update`, `test/migration`, כולל תתי-תיקיות), עם `tool/flutter_test_in_ram.sh --coverage`:
  - בסיס (upstream/dev f742cba60): ‏2002 עברו / 20 דולגו / 7 נכשלו.
  - ענף: ‏1994 / 20 / 7.
  - ההפרש (‎-8) הוא בדיוק ההרצות שהוסרו: 1 + ‏2×2 + 1 + 1 + 1.
  - 7 הכישלונות זהים בשני הצדדים: בדיקות של תיקייה מוגנת מכתיבה ו-SQLITE_READONLY ב-`library_update_repository_test`, ‏`wal_fallback_connection_test` ו-`file_sync_*`. הן נכשלות כי ההרצה היא כ-root.
- כיסוי: בבסיס 35066 שורות מכוסות, בענף 35064. נוספה שורה 1, ו-3 שורות אבדו (`db_read_worker.dart:1110`–`1112`). אלה ענף תום-הזמן של פקודת מחזור חיים, שתלוי בתזמון. הרצת חמשת הקבצים של ההסרות לבדם על הבסיס, כולל הבדיקות שהוסרו, לא מגיעה לשורות האלה (0 פגיעות).
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על 6 הקבצים.
- רק קבצים תחת `test/` השתנו. אף תג issue לא הוסר. אף PR פתוח (28 נכון ל-26.12) לא נוגע באחד מ-6 הקבצים.

<!-- SUITE -->
