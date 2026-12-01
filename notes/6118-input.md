# #6118 [דיווח מהתוכנה] רווח גדול בחלון
filed: 2026-11-26 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

בפופאפ שקופץ כשעומדים על קישור לגמ', יש רווח מדי גדול כאשר יש מעבר בין עמוד לעמוד. מצו"ב צילום מסך:

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 22631) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/e62230ec-638b-415d-a106-ea32a89230f6)

<!-- app-report: e62230ec-638b-415d-a106-ea32a89230f6 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:47:
### אבחון מתוקן — המעבר שבצילום זוהה; הרווח לא שוחזר בעיבוד HEAD שנבדק

בצילום מופיע המעבר **מסוף כתובות כב. לתחילת כב:**: סוף המשפט ״אף בזו, אם נתנה״, כותרת ״דף כב:״ והמשכו ״אמתלא לדבריה — נאמנת״. אין צורך לבקש שוב את מראה המקום כדי לבדוק את הרווח הזה.

#### מה נמצא במקור ובמסד

ב־[v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), בספר כתובות (`bookId=116`), נמצאות שלוש שורות עוקבות:

| אינדקס מקור | מזהה שורה | תוכן |
|---|---|---|
| `555` | `6228027` | הפסקה המסיימת את כב. במילים המופיעות בצילום |
| `556` | `58542` | `<h2>דף כב:</h2>` |
| `557` | `6228028` | תחילת כב:, המשך אותו משפט |

שתי פסקאות הטקסט זהות ל־`text[42][10]` ול־`text[43][0]` ב־`Ketubot/merged.json` שב־[ייצוא Sefaria המדויק של הבנייה](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1). **אין ביניהן שורת טקסט ריקה, ולכותרת אין style או שוליים מפורשים.**

[`Link.content` מחבר את שורות הטווח באמצעות `<br>`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/db_read_worker.dart#L69-L82), ולכן גבול העמוד מגיע לתצוגה בצורה `…<br><h2>דף כב:</h2><br>…`. כותרת בלוק באמצע מסמך HTML מקבלת [שולי ברירת מחדל של `0.83em` ב־renderer](https://github.com/Otzaria/flutter_widget_from_html/blob/57080495ee8b89aeee156a4440b6de1c5e0f7ef2/packages/core/lib/src/core_widget_factory.dart#L1239-L1244), ומעבר השורה שאחרי הבלוק מוסיף רווח נוסף. זה מסביר מנגנון רווח שניתן לשחזר מהנתונים עצמם.

#### מה שוחזר ומה כבר קיים ב־HEAD

ב־HEAD שנבדק (`48c441b8c442`) כבר קיים [עיבוד ממוקד לכותרת כזאת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/misc/link_context_menu_entry.dart#L104-L167): כותרת בשורה נפרדת, בלי עיצוב פריסה מפורש, מקבלת `display:inline`; גבולות השורות נשמרים. [תצוגת הקישור מפעילה אותו לפני הרינדור](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/misc/link_context_menu_entry.dart#L398-L410). הטיפול קשור ל־[#5022](https://github.com/Otzaria/otzaria/pull/5022), שמוזג ב־13.11.2026, ול־[#5098](https://github.com/Otzaria/otzaria/pull/5098), שמוזג ב־15.11.2026, בקומיט `cffc03f94a8d5b64225ab562da13c3127cc5e828`. הדיווח הזה נפתח ב־26.11, לאחר שתי ההכנסות ל־dev; התאריכים לבדם אינם מוכיחים מה נכלל בבינארי של המדווח.

גם ה־callers נבדקו: [חלונית קישור פנימי](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/misc/link_preview_overlay.dart#L36-L63) בונה `LinkHoverPreviewContent`, וכך גם [תצוגת הקישור מתפריט ההקשר](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/widgets/misc/link_context_menu_entry.dart#L76-L86). ה־caller של [התצוגה המשולבת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/combined_view/combined_book_screen.dart#L599-L625) שולח את הקישור למסלול הראשון. בשני מסלולי הקישורים הללו מופעלת ההמרה שנבדקה. הצילום החתוך אינו מבחין מאיזה מהם נפתחה החלונית, ולא הורצה כאן החלונית המלאה.

הרצתי בדיקת Flutter מבודדת עם **שלוש שורות המסד האמיתיות**, גופי `_inlineHeadingLines` ו־`_canInlineHeading` המקוריים, וגרסת `flutter_widget_from_html_core` המדויקת מה־lockfile. נמדד המרחק בין שורות הטקסט לכותרת:

| תצוגת HTML ב־fixture | לפני הכותרת | אחרי הכותרת |
|---|---:|---:|
| ללא עיבוד הכותרת, טקסט ×1 | 27.89px | 60.39px |
| עם עיבוד HEAD, טקסט ×1 | 0.50px | 0px |
| ללא עיבוד הכותרת, טקסט ×2 | 54.78px | 120.78px |
| עם עיבוד HEAD, טקסט ×2 | 0px | 0px |

גודל הכותרת נשמר. אלה מדידות של ה־fixture, **לא מדידות מתוך צילום המסך או מן ההתקנה של המדווח**. הבדיקה משתמשת ב־Flutter 3.47.7 המקומי; היא אינה הפעלה מלאה של חלונית האפליקציה, `SmartTextWidget` ו־Windows ב־SDK 3.47.9 הנדרש ב־HEAD.

#### המשמעות לטיפול

אין בסיס למחיקת כותרות או שורות מן הספרייה: נתוני הגבול שנבדקו תקינים, והטיפול ברווח צריך להישאר בתצוגה המקדימה. הצעד הבא הוא אימות אותו מעבר בחלונית המלאה בבנייה שמכילה את #5098. אם הרווח נשאר, יש ללכוד באותה פתיחה את ה־HTML שנמסר ל־`LinkHoverPreviewContent`, גרסת הספרייה והמסלול שהפעיל את החלונית, ולהשוותו לדוגמה שאומתה כאן. הצילום אינו מזהה את מזהה הקישור המלא או את גרסת הספרייה המותקנת.

לרגרסיה יש להוסיף את הגבול האמיתי הזה ל־[בדיקות החלוניות הקיימות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/widgets/misc/link_preview_heading_gap_test.dart#L213-L260), בשני סוגי החלוניות ובשתי הגדלות, תוך שמירת העתקה ועיצוב מפורש. **הקלט המסוים מתאים לתיקון הקיים ונבדק ברמת פונקציות ו־renderer; אין כאן קביעה שהתקנת המדווח כבר נפתרה.**

<!-- otzaria-issue-audit:2026-11-28:6118 -->

**palmoni5** 2026-11-29T21:46:
הוספה ב  #6353

