READY
QA בלתי תלוי (worker 99-U2) ל-7101s13. לא נדרשו קומיטים; הענף לא השתנה.
ענף: feat/default-text-column-width-7101 @ 8eabed88dba89d6e0715aa5c8a25b6a267ea07ae (2 קומיטים על upstream/dev 6f0668b34c — dev לא זז).
כותרת PR: תיקון issue #7101 — רוחב טקסט של 30 ס"מ כברירת מחדל בהתקנה חדשה.
החלטה: Nathaniel-260 (13.12 08:25Z) "אני חושב שכדאי" על "להקטין מעט" של palmoni5. אין הגדרה חדשה (רק ערך ברירת מחדל של הגדרה קיימת). הערך 30 ס"מ והשאלה אם להחיל על משתמשים קיימים — פתוחות וכתובות ב-BODY; ההחלטה של המפיק (רק התקנה חדשה) שמרנית ונכונה.
הוכחת כשל על הבסיס: settings_repository_test.dart של הענף הועתק ל-upstream/dev — "loadSettings initializes defaults when fontFamily is null" נכשלת; בענף 36/36.
סקירה: הערך נכתב רק ב-_writeDefaultsToStorage, שנקרא כש-settings_initialized=false — התקנה חדשה, וגם אחרי "איפוס הגדרות" (HiveCache.clearAllPreferences) — עקבי. 30*96/2.54 הוא בדיוק עצירה של הסליידר (_pxPerCm=96/2.54, טווח 10–40 ס"מ), כך שההגדרה מציגה "30 ס"מ". ה-fallback ב-loadSettings (defaultValue: 0) ו-SettingsState.initial נשארו 0 — משתמש קיים בלי המפתח לא משתנה, בכוונה.
בדיקות (341 קובצי בדיקה שמייבאים את settings_repository.dart או נוגעים ב-textMaxWidth/key-text-column-width, ‏flutter test -j 2): ענף 6332 עברו / 11 דולגו / 6 נכשלו; בסיס 6332 / 11 / 6 — אותן 6 בדיוק (diff ריק): library_update_repository_test ×4 (SQLITE_READONLY/תיקייה חסומה), library_package_import_bloc_test ×1, plugin_bridge_adapter_test ×1 — בדיקות הרשאת כתיבה שנכשלות כ-root בענן, לא קשורות.
dart analyze ו-dart format על הקבצים שנגעו — נקיים.
קונפליקטים: merge-tree מול dev נקי; מול 52 ה-PR הפתוחים — אין קונפליקט חדש. אין PR פתוח על #7101; ה-issue פתוח.
ויזואלי: כן — BODY עדיין עם REAL SHOTS NEEDED; worker 99-U6 מצלם כעת (claim/fix-7101s, 10:10Z). להחליף את ה-BODY בזה של prbody/7101s-fix כשיהיה.
