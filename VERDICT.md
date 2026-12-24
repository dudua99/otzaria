READY
NEEDS LIBRARY MERGE: PATCH-otzaria_library_updater.diff (ללא שינוי מה-fix; על Otzaria/otzaria_library_updater main ‏97a89be). אחרי המיזוג — קומיט אחד בענף שמעדכן את ה-ref של seforim_library_updater ב-pubspec.yaml + pubspec.lock. הענף עצמו אינו נוגע ב-pubspec (אין pin לפורק); נבדק עם path override מקומי שלא נכנס לקומיט.

ענף: perf/unpack-from-parts-size-unpack @ 41ef5fe0e (שני קומיטי QA מעל 7a1e23eed; merge-tree מול dev ‏b872addec נקי; 53 PR פתוחים — אין קונפליקט חדש).
כותרת PR: התקנה והורדה מלאה: חילוץ ישיר מחלקי ה-DB, בלי לחבר אותם לעותק של 2.17GB (Refs #1692)
קומיטי QA: 118592011 פישוט (LibraryPartsExtractor עם onProgress בשם → ZstdStreamExtractor.extractPartsToFile היא ברירת המחדל, _extractZstParts נמחקה; EtaPhaseKind.join והטקסט "מחבר חלקים…" נמחקו — אין להם משתמש; הבדיקה עברה לשלב hash). 41ef5fe0e בדיקה חדשה: חלק שנמחק בין ההורדה לחילוץ → שגיאה בלי DB, הניסיון הבא מוריד רק אותו. שורות נטו ב-lib: ‎+209 → ‎+190.

10 הסעיפים של notes/size-unpack-qa.md:
1. רק נכס ה-DB הראשי מקבל split (קטלוג/מילון/תלמוד — אף פעם; _fetchLatestDatabaseAsset הוא המקום היחיד שממלא split, והנכס isTar:false, isCompressed:true). ענפי tar/לא-דחוס לא יכולים לקבל נכס מפוצל → אין מה לבדוק שם.
2. EtaPhaseKind.join — נמחק (lib נקי; רק Swift של download_assistant משתמש במושג משלו).
3. FormatException/PatchDownloadException → invalidate (בתים נשמרים, סימונים נמחקים); FileSystemException (חלק חסר, דיסק מלא) → בלי invalidate, וחלק חסר יורד מחדש לבדו בניסיון הבא (בדיקה חדשה, עוברת). אין לולאה.
4. כל חלק תקין והשלם שגוי → PatchDownloadException → invalidate → ניסיון הבא: hash לכל חלק ואותה שגיאה, בלי הורדה — כמו כשל חיבור היום (שם גם invalidate). לא מתבצע ניסיון אוטומטי.
5. הנעילה (SQLite EXCLUSIVE, בין תהליכים) שוחררה גם קודם לפני החילוץ מהארכיון המחובר. מופע שני בהתקנה ראשונה כבר מתנגש היום על אותו DB; בעדכון הכול תחת withFileOperationLock('update-pipeline'). אין מרוץ חדש מעשי.
6. נהרג באמצע חילוץ → החלקים + סימונים נשארים, הריצה הבאה 0 בקשות (download_step 23–38ms במדידה). ניקוי: ביטול לא מחק גם קודם; _deleteStalePatchFiles נוגע רק ב-patch-*.db; בהצלחה deleteSplitDownload (בלוק וריפוזיטורי). אין מקום אחר שמכיר את שם ה-temp.
7. מראה/תיקייה מוכנה: LibraryMirrorPatchDownloader דורס רק downloadAndExtract; ה-DB המלא עובר באותו מסלול דרך לקוח ה-HTTP של המראה.
8. מקום: חלקים חלקיים → peak=retained=size−reusable; ארכיון מחובר שלם → 0; שניהם → 0 (החלקים נמחקים באימוץ). הסכום הסופי לא השתנה.
9. Windows: מחיקה שקטה שנכשלה משאירה 2.17GB — בדיוק כמו היום עם הארכיון המחובר (deleteDownloadWithSidecars). לא גרוע יותר.
10. גרסה ישנה אחרי חדשה: מאמצת חלקים מסומנים ומחברת. חדשה אחרי ישנה: מאמצת ארכיון מחובר (0 בקשות). פורמט הסימונים לא השתנה.
מדידה עצמאית (v44 אמיתי, taskset -c 0; 40% אי אפשר כאן — אין cgroup): עם מטמון after 28.4 / before 30.1 שנ' (חציון 3); ריקון מטמון לפני כל שלב 29.8 / 31.5; CPU ‏29.0 / 29.9; קריאה 2.17GB / 4.34GB, כתיבה 4.44 / 6.61GB; cmp זהה בכל 6 הסבבים.
בדיקות: updater 1157/18/2 מול 1148/18/2 (אותן 2); app רוחבי 9,374/80/6 מול 9,367/80/6 (אותן 6, root). analyze כל הפרויקט נקי, format נקי, ui_lint בלי חדשות.
לא נמצא מקרה שבו המשתמש מקבל תוצאה גרועה יותר. בדיקה מקומית מומלצת: התקנה ראשונה ב-Windows עם אנטי-וירוס פעיל.
