READY
ענף: refactor/split-d-2912 @ 9c1813b56 (= wip/fix-split29d; 5 קומיטים על upstream/dev 26b643ca2, קומיט אחד לכל קובץ חדש). dev זז מאז בקומיט אחד (bcaafd11b, עדכון חבילות): merge-tree נקי.
המשך של split29d (אותה שגרה, ריצה קודמת נקטעה ב-14:39Z); בריצה הזו הושלמו הוכחות 4 ו-5, והוכחות 1, 3, 6 נבדקו שוב.
קבצים: app_fonts.dart 1632->1130 (+font_models 114, sfnt_font_coverage 296, system_font_family_accumulator 107); calendar_times_panel.dart 1387->757 (+calendar_time_entry 114, zman_card 536).
לא פוצלו: system_settings_tab.dart, shortcuts_settings_tab.dart, כי PR #3036 הפתוח נוגע בשניהם (נבדק שוב 29.12 ערב). אין PR פתוח אחר שנוגע בקבצים. אין התנגשות עם fix/search-taamim-font-8469.
שינויי שמות (כולם בתוך התיקייה): _sfntSupportsHebrew/_sfntScripts/_sfntSupportsTaamim/_sfntMapsSpace/_sfntCoversAny/_sfntCategory -> בלי קו תחתון (פונקציות ברמת הקובץ); _FamilyAccumulator->SystemFontFamilyAccumulator; _FontFaceInfo->SystemFontFaceStyle; _faceKey->systemFontFaceKey; _splitFaceKey->splitSystemFontFaceKey; _pairedEntry->pairedCalendarTimeEntry; _ZmanCard->ZmanCard (+super.key); _ZmanRowLayout->ZmanRowLayout; _runZmanAlertOp->runZmanAlertOp.
הוכחה 1: split_check.py 26b643ca2..HEAD: MISSING code 57 / ADDED code 61, כולן שינויי השמות למעלה. בדיקה מכנית: אחרי החלת מפת השמות והסרת static, תווי MISSING מוכלים בדיוק ב-ADDED, והעודף הוא רק 'as zmanim_helpers;', 'super.key,' ופסיק אחד של dart format. names gone = רק השמות שהוחלפו. הפלט ב-split_check.txt.
הוכחה 2 (ריצה קודמת): ספירות ההפניות ב-lib+test זהות לפני ואחרי (רשימה ב-BODY).
הוכחה 3: flutter analyze על כל הפרויקט נקי; dart format נקי על 7 הקבצים; ui_lint exit 0, baseline לא השתנה.
הוכחה 4: flutter test מלא ב-60 קבוצות, ענף מול 26b643ca2: זהה בכל קבוצה. 41369 עברו / 362 דולגו / 22 נכשלו בשני הצדדים, אותם כשלים (סביבה). TABLE-SUITE.tsv.
הוכחה 5: בנייה Linux debug + Xvfb + ספריית v41, אותו תסריט על dev ועל הענף: 13 גופני מערכת עבריים עם אותה קטגוריה ואותה תמיכה בטעמים, לוח שנה עם 14 ZmanCard, הגדרות נפתחו; הלוגים זהים, 0 FLUTTER ERROR.
הוכחה 6: כל קובץ חדש מייבא תת-קבוצה של ה-imports של הקובץ המקורי.
לא נמצאו באגים בדרך.
