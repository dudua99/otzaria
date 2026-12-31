READY
branch: refactor/split31-c @ cec4c071c (3 commits על upstream/dev aa70ad07f; wip/fix-split31c זהה)
קבצים: lib/search/seforim/seforim_backend.dart (1640 -> 1252) ו-lib/update/signature/openpgp.dart (1655 -> 1512). אף PR פתוח מתוך ה-70 (נבדק ב-31.12 14:00Z, diff מול merge-base) לא נוגע בהם, וגם לא split31a/b/d.
קבצים חדשים: book_catalog.dart (295, קובץ רגיל, מיוצא), seforim_user_index_store.dart (107, part: משתמש במשתנים הפרטיים של SeforimBackend), openpgp_armor.dart (150, קובץ רגיל, מיוצא).
שינויי שמות: אין. אף קורא לא שונה, כי הקבצים הישנים מייצאים את החדשים.
הוכחה 1, split_check: MISSING code 0, MISSING other 0, ADDED code 0, names 78->78. RUNS: כל קובץ חדש הוא בלוק רציף אחד. ADDED: 14 שורות import/export/part בלבד (6 ייבואים בראש book_catalog.dart, import+export של book_catalog ו-part ב-backend, part of, ב-openpgp_armor: dart:typed_data ו-openpgp.dart, import+export של openpgp_armor ב-openpgp.dart; dart:convert עבר ל-armor).
הוכחה 2: מספר ההפניות לכל אחד מ-11 השמות שעברו זהה לפני ואחרי. אין שמות שמועברים כמחרוזת, אין @visibleForTesting ואין override בקוד שעבר.
הוכחה 3: flutter analyze על כל הפרויקט נקי, dart format נקי, ui_lint exit 0 (baseline ללא שינוי).
הוכחה 4: CI של ה-fork, run 52980792641 (branch) מול 52972018728 (dev aa70ad07f): כל רסיס זהה, 40519 עברו ו-195 דולגו, 0 נכשלו. Windows: 25 עברו ו-16 דולגו בשני הצדדים. בנוסף מקומית: test/update+search+semantic_search+indexing זהים (3862/23/4; 4 הכישלונות זהים ונובעים מריצה כ-root). מטריצת gpg: 69/69 בשני הצדדים. Signing Guard (run 52980851393) עבר.
הוכחה 5: Linux Xvfb, ספרייה v41: האפליקציה עולה, BookCatalog.load מחזיר 8270 ספרים, dearmorAll על key.asc מחזיר בלוק אחד של 2853 בתים, operations() מוכן, 0 FLUTTER ERROR. התוצאה זהה ל-dev. הערה: אחרי סוף הבדיקה מופיע StateError של IndexingBloc (הודעת התקדמות מבניית האינדקס מגיעה אחרי teardown). זה קרה גם ב-dev (ריצה 2 מתוך 2), כלומר מרוץ ברתמת הבדיקה ולא שינוי. ה-branch: 2/2.
הוכחה 6: אף ייבוא חדש לא מגיע ל-main.dart. הקבצים החדשים מייבאים רק מה שהקובץ המקורי כבר ייבא.
merge-tree מול 70 ה-PR הפתוחים: 0 התנגשויות חדשות.
להחלטת המתאם: ה-commit השלישי נוגע ב-lib/update/signature (נתיב חתימה: Signing Guard ו-signing_openpgp רצים על PR). את signing_openpgp לא ניתן היה להפעיל ב-fork (404). אם לא רוצים לגעת שם, להשאיר את cec4c071c בחוץ; שני ה-commits הראשונים עומדים בפני עצמם.
מה לא פוצל ולמה: SeforimBackend היא מחלקה אחת עם נושא אחד (כ-1170 שורות); OpenPgpKeyBundle וחבריה חולקים קבועים ופונקציות פרטיים רבים (_tag*, _sig*, _digest...).
נמצא בדרך: אין.
