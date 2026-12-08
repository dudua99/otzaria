# #5303 [דיווח מהתוכנה] העתקת גרשיים
author: app/otzaria-bot  assignees: palmoni5

### תיאור

כשאני מעתיק טקסט הוא לא מעתיק את הגרשיים או הגרש שיש בטקסט המועתק.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/19f0b231-3e9a-4ccc-bd3f-ff5f66e4a63f)

<!-- app-report: 19f0b231-3e9a-4ccc-bd3f-ff5f66e4a63f -->
<!-- app-labels: from-app, bug, platform:windows -->

---
**otzaria-bot** 2026-11-19T08:02
**נשלח מייל למדווח**

נושא: שאלה על הדיווח — #5303

> 1. מאיפה העתקת: מספר רגיל (טקסט), או מספר שנראה כמו דף סרוק (PDF)? בזמן הדיווח היה פתוח אצלך 'עירובין' בתצוגת PDF.
> 2. אם זה היה ספר רגיל: האם בסרגל שמעל הספר היה מופעל הכפתור להסתרת סימני הפיסוק?
> 3. אפשר לכתוב מילה אחת לדוגמה, איך היא בספר ואיך היא יצאה אחרי ההעתקה?

[report link removed]

<!-- app-report-contact: 19f0b231-3e9a-4ccc-bd3f-ff5f66e4a63f -->

---
**otzaria-bot** 2026-11-19T13:04
**תשובת המדווח במייל**

> למשל עכשיו העתקתי ממסכת "עד חצות" ממסכת ברכות דף ב' עמוד א, מתצוגת ספר רגיל (לא pdf) וזה לא העתיק לי את הגרשיים (העתקתי בהעתקה רגילה - לא בהעתקה מיוחדת.

[report link removed]

<!-- app-report-reply: 19f0b231-3e9a-4ccc-bd3f-ff5f66e4a63f -->

---
**yom-chadash** 2026-11-28T19:44
<!-- otzaria-issue-audit:2026-11-28:5303 -->
### דוגמת ברכות נבדקה מול המקור, המסד ופונקציות ההעתקה

ההבהרה התקבלה: זו העתקה רגילה מספר טקסט בברכות ב׳ ע״א, לא PDF. אין צורך לחזור לשאלה על סוג הספר. בדקתי את שני המופעים שבהם **״עד חצות״ מוקף גרשיים** בפסקאות המשנה:

| כתובת ב־v41 | שורה ואינדקס | מה נמצא |
|---|---|---|
| ברכות ב ע״א, פסקה ד | `6200279`, אינדקס `5` | שני תווי `U+05F4` סביב `עַד חֲצוֹת` |
| ברכות ב ע״א, פסקה ה | `6200280`, אינדקס `6` | אותם שני תווים סביב הביטוי |

שתי השורות זהות בייט לבייט ל־`text[2][3]` ול־`text[2][4]` של ברכות ב[ייצוא ששימש ל־v41](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1), גם ב־`merged.json` וגם ב־`William Davidson Edition - Vocalized Aramaic.json`. [ניקוי שורה ביבוא](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaImportText.kt#L114-L131) אינו משמיט כאן את הגרשיים; הם נמצאים בתוכן המפוענח מ[מסד המהדורה](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443). לכן אין במקרה הנבדק חסר שמצריך תיקון טקסט הספר.

**מה קורה בהעתקה הנוכחית:** גם פעולת העתקה רגילה [מבקשת את פרופיל ערוץ ההעתקה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/selection/selected_text_copy.dart#L173-L214), ולא רק פעולת ״העתק כ…״. [ערוץ ההעתקה יורש מהתצוגה אם אין עקיפה מפורשת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_display/models/text_display_slot.dart#L73-L95). כאשר הפרופיל מסתיר פיסוק, [`applyTextDisplayProfile`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_display/text_display_transforms.dart#L7-L21) מפעיל את הסרת הפיסוק, וזו [מסירה מירכאות ציטוט שאינן ראשי תיבות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/utils/text/text_manipulation.dart#L546-L550). האמירה ״העתקה רגילה״ לבדה אינה שוללת את ההגדרה הזאת.

הרצתי את גופי פונקציות החיתוך והעדפות ההעתקה המקוריים של `dev@48c441b8` על שתי הפסקאות: בחירה מלאה, בחירת הביטוי עם ניקוד ובחירתו בלי ניקוד. כשהפרופיל מציג פיסוק, **שני הגרשיים נשמרו גם בטקסט הפשוט וגם ב־HTML**; כשהוא מסתיר פיסוק, שניהם הוסרו. נבדק גם הגרש העברי ב־`גְּמָ׳` שבפסקה הבאה (`6200281`), וזה נשמר בשני המצבים. בסך הכול עברו 14 בקרות. הבדיקה כוללת את חיתוך ה־HTML, ולכן אינה מסתפקת בכך שהטקסט המקורי מכיל גרשיים.

**גבול הממצא:** לא הופעלו Windows, בחירת הטקסט באמצעות העכבר או לוח המערכת, ולא ידועות הגדרות פרופיל ההעתקה של המדווח. זו הוכחה להתנהגות הפונקציות על נתוני v41, ולא הוכחה שהדיווח ההיסטורי נבע מהגדרה מסוימת או שכבר תוקן. הגרש הבודד מהתיאור הכללי עדיין אינו דוגמה מזוהה מלבד הבקרה הנוספת שביצעתי.

**הטיפול הממוקד:** לבדוק את אותו ביטוי כשהבחירה כוללת במפורש את שני הגרשיים, ולציין האם פיסוק מוצג בתצוגה ובערוץ ההעתקה. אם ההסתרה מכוונת, יש להשתמש בפרופיל שמציג פיסוק. אם שניהם מוצגים והגרשיים עדיין חסרים, לשמור בבניית אבחון את `plainText` של הבחירה ואת זוג תוצרי ההעתקה לפני הכתיבה ללוח: כך ניתן לקבוע אם התווים אבדו כבר בבחירה, בעיבוד, או רק בהדבקה ליישום היעד. השוואה להדבקת טקסט פשוט תפריד גם בין נתיב הטקסט לנתיב HTML. אין לתקן את מסד הספר או להסיר את מסנן הפיסוק בכל המצבים על סמך התיאור הקיים.

**רגרסיה לתיקון שיימצא:** שתי הפסקאות האמיתיות, בחירה מלאה וחלקית הכוללת גרשיים, ניקוד מופעל/כבוי, פרופיל שמציג פיסוק לעומת פרופיל שמסתיר אותו, וגרש בראשי תיבות. התוצרים בטקסט וב־HTML צריכים להתאים להגדרה, ובדיקה ב־Windows צריכה לאשר שגם ההדבקה שומרת אותם. המידע החדש המינימלי שנותר הוא מצב הפיסוק/פרופיל ההעתקה, תחום הבחירה ויישום ההדבקה בבנייה מזוהה.

---
**otzaria-bot** 2026-12-03T03:21
**נשלח מייל למדווח**

נושא: המשך לדיווח #5303 — העתקת גרשיים

> שלום, תודה על ההבהרה!
> כדי שנבין בדיוק למה הגרשיים והגרש לא מועתקים אצלך, נשמח לבדיקה קצרה:
> 
> 1. כשאתה מסתכל על "עד חצות" בברכות דף ב' ע"א בתוכנה, האם המירכאות כן מופיעות על המסך? ובהגדרות התצוגה/העתקה (בסרגל הספר ובמסך ההגדרות), האם האפשרות להסתרת סימני פיסוק כבויה גם לתצוגה וגם להעתקה? (כאשר הסתרת סימני פיסוק מופעלת בהעתקה, התוכנה מסירה מירכאות ציטוט גם בהעתקה רגילה).
> 2. אם סימני הפיסוק מוצגים גם בתצוגה וגם בהעתקה ובכל זאת המירכאות חסרות: לאיזו תוכנה אתה מדביק (למשל Word או פנקס רשימות)? ואם תדביק כטקסט פשוט (למשל בפנקס רשימות או עם Ctrl+Shift+V), האם המירכאות כן מופיעות?
> 3. ציינת שגם גרש בודד לא מועתק — תוכל לכתוב דוגמה למילה אחת שבה חסר גרש בהעתקה?

[report link removed]

<!-- app-report-contact: 19f0b231-3e9a-4ccc-bd3f-ff5f66e4a63f -->

---
**otzaria-bot** 2026-12-08T11:46
**תשובת המדווח במייל**

> 1.
> בהעתקה ובתצוגה הסימני פיסוק מופיעים ומסומנים [ובין בהעתקה רגילה ובין בהעתקה כמו בתצוגה] זה לא מעתיק גרשיים לוורד אבל לפנקס רשימות הוא כן מעתיק גרשיים.
>   2.
> דרך אגב שמתי לב שזה רק בגרשיים שנמצאות סביב למילה ולא בגרשיים של ראשי תיבות כמו למשל בתיבת רש"י.
>   3.
>  לגבי גרש אחד אין לי כרגע דוגמא, אם אני אתקל בזה שוב אני אשלח.

[report link removed]

<!-- app-report-reply: 19f0b231-3e9a-4ccc-bd3f-ff5f66e4a63f -->

## 8.12 coordinator: local Windows + Word test
- palmoni5 (issue comment 8.12 14:32) independently reached the same conclusion as prbody/5303r-fix: in the Dart code there is no path where plainText keeps the gershayim and htmlText drops them; Windows/Word check needed.
- Coordinator ran it on Windows 11 + Word 16.0 (COM, Selection.Paste): wrote CF_HTML exactly as CopyUtils.buildStyledHtml builds it (`<span dir="rtl" style="font-family: FrankRuhlCLM; font-size: 25.0px; direction: rtl;">`) + CF_UNICODETEXT, text with U+05F4 around a word (״עַד חֲצוֹת״), acronym with U+05F4 and acronym with U+0022. Variants: FrankRuhlCLM / Arial / no font-family / &#x5F4; entity, and keep-text-only. **All kept all 3 U+05F4 and the U+0022** — Word 16 does NOT drop them on import.
- So the loss is not in Word's HTML import of what buildStyledHtml produces. Remaining suspects: what the installed 0.9.98+99803 actually puts on the clipboard (live copy automation did not work here), or the reporter's Word (AutoCorrect / older version / font without the glyph — a missing glyph would show as empty box, not vanish).
