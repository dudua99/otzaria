READY
QA בלתי תלוי ל-7968: ענף fix/settings-search-commentary-panel-7968 @ ce33d094c (ללא קומיטים חדשים מה-QA; 2 קומיטים מעל upstream/dev a1ec75174, ש-dev עדיין עליו).
כותרת PR: תיקון issue #7968 — חיפוש בהגדרות מוצא את "פתיחת פאנל המפרשים בפתיחת ספר". Fixes #7968 (תיקון מלא).
שורש: אומת — 5826c9d4d (palmoni5, 21.6) הוסיף את SettingsSwitchTile בלי SettingsSearchEntry.
התיקון: רשומת חיפוש בלבד (design.layout.commentary_open, כרטיס design.layout = "חלוניות עזר", ממוקמת בין רשומת חלונית הניווט לרשומת ההערות — אותו סדר כמו המתגים במסך). אין מפתח הגדרה חדש, אין שינוי ב-SettingsState/Repository.
לחיצה על תוצאה: ההבזק הוא לפי cardId (SettingsAnchor/flashNotifierFor) — מבזיק את כרטיס "חלוניות עזר", כמו כל שאר הרשומות.
מחוללים: tool/generate_search_index.dart — "Index up-to-date" (ה-.g מפזר את searchEntries, אין צורך בעדכון); tool/generate_settings_l10n.dart — "Catalog up-to-date" (2097). settings_en.arb תקין כ-JSON.
fail-on-base: הבדיקה החדשה מול lib/settings של dev — 0 עברו / 5 נכשלו; בענף 5/5.
test/settings -j 1: ענף 1406 עברו / 2 דולגו / 2 נכשלו; dev 1401 / 2 / 2. אותם 2 כשלים בשני הצדדים (orphan_library_service_test, personal_books_import_service_test — הרשאות כתיבה כ-root).
dart analyze + dart format --set-exit-if-changed נקיים (design_settings_tab.dart, settings_catalogs.g.dart, הבדיקה); ui_lint — 0 הפרות חדשות.
התנגשויות: merge-tree מול dev נקי; מול 52 ה-PR-ים הפתוחים אין התנגשות חדשה (6220, 6283, 6319 מתנגשים כבר מול dev, ללא שינוי). 7919/7911/7843/7074/3036 נקיים.
REAL SHOTS NEEDED: חיפוש "מפרשים" בהגדרות לפני/אחרי + לחיצה על התוצאה (גלילה והבזק לכרטיס "חלוניות עזר"). לא צולם בריצה הזו.
