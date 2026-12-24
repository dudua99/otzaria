READY
ענף: refactor/unused-assets-r24-assets @ 87032fbbd (ללא שינוי ב-QA; מעל upstream/dev 4d8293300 הנוכחי, מיזוג נקי)
כותרת PR: ניקוי: קבצים שנארזים באפליקציה בלי משתמש (Database.sq וזהויות המודל round2)
Refs #1692 (אין issue לסגור). ניקוי קטן: 16.7 KB גולמי, ‏−402 שורות ב-lib.

QA בלתי תלוי (99-U7, session 06:56Z):
1. Database.sq: ‏git grep ב-upstream/dev — השם מופיע רק ברשימת QueryLoader. אין קוד/tool/workflow/docs שקורא אותו. תוספת: palmoni5/נתנאל_26 עדכנו אותו יחד עם database.dart עד 4651efe00 (21.7), ומאז palmoni5 עצמו הוסיף טבלאות (16a055ff3, 1195bd2ba, 35d277378, 357610dfc) בלי לעדכן — ההרגל נזנח. נכתב ב-BODY תחת "להחלטת המתחזקים" (אפשר לוותר על 11c02fcfb בלבד).
2. round2 model.json: הקורא האחרון הוסר ב-138dc9a12 (אומת ב-git log -S). אין טעינת נכס דינמית (rootBundle עם נתיב מורכב / AssetManifest) בקוד הסמנטי; תיקיות legacy מזוהות לפי שם (kLegacySemanticModelFolderNames). כלי השחרור (tool/release, library-release-sync.yml) קוראים רק catalog.json/qa491. docs/download_assistant.md מזכיר round2 כתג שחרור חיצוני — לא את הנכס.
3. pubspec: רק 2 שורות ברשימת הנכסים; pubspec.lock לא השתנה (lockfile_guard לא מופעל).
4. כשל על dev: שתי הבדיקות החדשות הועתקו ל-4d8293300 ונכשלו (['Database.sq'], שני קובצי round2); עוברות בענף.
5. בדיקות (flutter test -j 4: test/migration test/semantic_search test/data_providers test/theme/fonts_test.dart test/plugins/bridge/plugin_semantic_api_test.dart): ענף 1906/4 דולגו/4 נכשלו; dev 1904/4/4. אותם 4 כשלים (הרשאות קבצים, root). הפרש 2 = הבדיקות החדשות.
6. flutter analyze: נקי. dart format על הקבצים שהשתנו: נקי. ui_lint --check: 0 חדשות.
7. merge-tree מול 40 PR פתוחים: אין התנגשות חדשה; אף PR לא נוגע בקבצים האלה.
8. QA.md סעיף 8: "מצב שהשתנה בזמן שהאפליקציה סגורה" — משתמש עם מודל round2 על הדיסק: הניקוי לפי שם תיקייה, ושדרוג המודל משווה לזהות המשפחה הנוכחית בלבד (נבדק ב-semantic_model_upgrade_test עם הזהות הישנה כ-fixture). שאר הסעיפים לא רלוונטיים (אין לוגיקה חדשה).
הערה: בדיקת semantic_identity_assets_test בודקת קבצים בתיקייה, לא את רשימת ה-pubspec — מספיק לשמירה מפני קובץ יתום.
אין שינוי חזותי.
