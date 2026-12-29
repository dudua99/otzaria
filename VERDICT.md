READY
ענף: refactor/split-a-2912 @ c9cb9daba (5 קומיטים מעל upstream/dev 26b643ca2, קומיט לכל קובץ שהוצא; כל קומיט עובר analyze בפני עצמו).
printing_screen.dart לא פוצל: PR פתוח #3036 (מרקר מובנה, לא טיוטה) משנה אותו. talmud_daf_view.dart פוצל ל-6 קבצים (TABLE.tsv).
הוכחה 1, split_check: שמות ברמה העליונה 11→11, אף שם לא נעלם. MISSING code 2, ואלה שתי שורות שהשתנו: maxScale נכתב TalmudDafPagerState.maxScale בקובץ ה-zoom, כי extension חייב לציין את שם המחלקה כשהוא ניגש לחבר סטטי שלה. ADDED code 10: אותן שתי שורות אחרי dart format (6 שורות), וארבעת השמות שברשימת ה-show של ה-export. השאר import/part/extension/סוגריים.
הוכחה 2: ספירת השמות הציבוריים ב-lib+test+tool+integration_test זהה, חוץ מ-+1 לשורת ה-export. ב-TalmudDafPagerState יש +7: export, 4 כותרות extension ו-2 הסטטיים. ספירת כל מזהה בקוד הספרייה זהה לפני ואחרי. אין שמות שהשתנו. שמות פרטיים חדשים: רק שמות ה-extension (_DafPagerToolbar, _DafPagerZoom, _DafPagerContextMenu, _DafPagerKeyboard).
למה נשאר pager של 1,677 שורות: זה State אחד. כל המתודות שקוראות ל-setState (בחירה בעכבר ובמגע, מחזור חיים, בנייה, החלפת מטמון) חייבות להישאר במחלקה: מ-extension הקריאה מסומנת invalid_use_of_protected_member, ולכן אי אפשר להעביר אותן בלי לשנות קוד.
הוכחה 3: flutter analyze על כל הפרויקט נקי. dart format נקי. ui_lint: 0 חדשות, baseline.json לא השתנה. אין קבצים שקוראים את המקור כטקסט, ואין workflow שמזכיר את הקובץ.
הוכחה 4: flutter test מלא, -j 4. ענף: 41,367 עברו, 334 דולגו, 20 נכשלו. dev: 41,367 עברו, 334 דולגו, 20 נכשלו. אותן 20 בדיוק (env_failures.txt): בדיקות הרשאות שנכשלות כי המכונה רצה כ-root, ובדיקות כלי אריזה.
הוכחה 5: build linux --debug תחת Xvfb עם ספרייה v44. האפליקציה עלתה ורצה 75 שניות בלי FLUTTER ERROR. tool/perf_probe/tzurat_hadaf_probe.dart (המסך שנגעתי בו) על מסד fixed-page מ-writeTestDb עם ה-fixture של ברכות ב.: נפתחו 8 עמודים, היו דפדוף, הגדלה וגרירה, 0 שגיאות. ב-v44 אין מהדורות fixed-page, ולכן נבנה מסד בדיקה.
הוכחה 6: לא נוסף ייבוא חדש לנתיב של main.dart. talmud_daf_view מייבא את talmud_daf_pager, ושם אותו קוד שהיה בקובץ.
קונפליקטים: merge-tree מול כל 30 ה-PRs הפתוחים, אין קונפליקט חדש. ל-#8342/#8345/#8346 לא נגעתי.
נמצא בדרך: אין.
