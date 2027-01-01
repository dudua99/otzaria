## פיצול קבצים ארוכים (split42)

שני קבצים ארוכים חולקו לקבצים קצרים, שלכל אחד מהם נושא אחד. **העברה בלבד**: אין שינוי בהתנהגות, בסדר או בטקסטים. commit אחד לכל קובץ חדש.

| קובץ מקורי | לפני | אחרי | קובץ חדש | שורות | מה עבר |
|---|---|---|---|---|---|
| `lib/text_book/view/text_correction_editor.dart` | 973 | 366 | `correction_text_diff.dart` | 112 | חישוב ההבדל ברמת מילה (`TextDiffOp`, `TextDiffSegment`, `computeTextDiff`) |
| | | | `correction_source_mapping.dart` | 204 | איתור הבחירה בשורת המקור הגולמית (`locateSelectionInLine`, `buildCorrectionTemplate`, `projectCorrectionSelection`, `hasRenderableMarkup`) |
| | | | `correction_diff_view.dart` | 315 | סימון היעד וההבדל ב-HTML ותצוגתם (`markTargetInHtml`, `correctionDiffHtml`, `TextCorrectionDiffView`, `CorrectionHtml`) |
| `lib/settings/panels/calendar_settings_panel.dart` | 911 | 634 | `ics_subscription_dialog.dart` | 88 | הדיאלוג "הוספת יומן מקישור" |
| | | | `google_calendars_picker.dart` | 202 | בחירת לוחות Google ודיאלוג הבחירה המרובה שלה |

בקובץ `text_correction_editor.dart` נשארו העורך עצמו, מצב הטיוטה ובדיקת ההצעה. בקובץ `calendar_settings_panel.dart` נשארו טאב ההגדרות, פריטי החיפוש וייבוא ICS.

- נתיב הייבוא הישן ממשיך לעבוד: `text_correction_editor.dart` מייצא (`export ... show`) כל שם ציבורי שעבר. אף קורא לא שונה.
- שינויי שם (3, כולם בתוך אותה תיקייה): `_isPlainTextRange` → `isPlainSourceRange`, ‏`_IcsSubscriptionDialog` → `IcsSubscriptionDialog` (ועם `super.key`), ‏`_pickGoogleCalendars` → `pickGoogleCalendars`.
- `tool/ui_lint/baseline.json` לא השתנה: שתי מתודות ה-`build` שיש להן רשומות נשארו בקובץ המקורי.

## בדיקות
- `split_check.py`: ‏NAMES ‏36 → 36. מה שחסר (14 שורות) הוא רק שלושת שינויי השם. מה שנוסף (22 שורות) הוא אותן 14 שורות עם השם החדש, ועוד 8 שורות של רשימות ה-`export show`.
- ההפניות לכל שם שעבר (ב-lib וב-test, בלי שורות import): אותו מספר לפני ואחרי. בכל אחד מ-11 השמות המיוצאים יש +1, וזו השורה שלו ברשימת ה-`export show`.
- `flutter analyze` על כל הפרויקט: No issues found. ‏`dart format` נקי. ‏`ui_lint --check`: אין הפרות חדשות.
- 130 קבצי בדיקה קשורים (כל מי שמייבא את שני הקבצים או את הקבצים שמייבאים אותם, וכל test/reports): בענף ‎+1737 -5, ובבסיס ‎+1737 -5. חמשת ה"כשלונות" זהים בשני הצדדים: אלה קבצי עזר בלי `main` שנכנסו לרשימה, ולא בדיקות.
- CI של ה-fork (Flutter Tests): כל 18 ה-jobs עוברים, בענף (ריצה 53115156746) ובבסיס (ריצה 53115158919). ה-shards זהים: ‏7734/19, ‏7769/44, ‏8253/11, ‏8410/82, ‏8553/47 (עברו/דולגו). בכל צד נכשלה בדיקה לא יציבה אחת ועברה בריצה החוזרת של ה-CI, ושתיהן בקבצים שהענף לא נוגע בהם: בענף library_index_life_test ‏("the books a running build wrote are searched"), ובבסיס plain_text_book_off_main_isolate_test.
- `flutter build linux --debug` הצליח. האפליקציה רצה 80 שניות תחת Xvfb בלי FLUTTER ERROR.
- בדיקה בלתי תלויה (QA): 293 קבצי בדיקה (כל מי שמייבא את שבעת הקבצים או משתמש בשמות שעברו, וכל test/text_book/view, ‏test/settings/panels, ‏test/reports), כמשתמש רגיל ולא root: בענף ‎+3594 ~8, בבסיס ‎+3594 ~8, בלי כשלונות. ‏`flutter analyze` נקי על כל אחד מחמשת ה-commits לחוד.
- merge-tree מול 83 ה-PR הפתוחים: אין התנגשות חדשה לעומת הבסיס. מול dev ‏1eb40eb62: נקי.

<!-- SUITE -->
