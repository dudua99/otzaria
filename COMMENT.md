@palmoni5 בדקתי אם יש דרך רשמית שוורד יתייחס להדבקה מאוצריא כ"הדבקה מתוכנות אחרות". בקיצור: לא מצאתי. לפי התיעוד של מיקרוסופט, אוצריא כבר אמורה להיחשב "תוכנה אחרת", כך שאין מה לשנות אצלנו.

**1. מה אוצריא שמה בלוח ב-Windows** (לפי הקוד ב-dev aa2dcb38d)
`CopyUtils.buildClipboardItem` ← super_clipboard 0.10.0-dev.2 ← `packages/super_native_extensions` (Rust, win32):
- `CF_UNICODETEXT` – הטקסט הפשוט. את `CF_TEXT`/`CF_OEMTEXT`/`CF_LOCALE` מייצרת Windows בעצמה.
- `HTML Format` (CF_HTML) – בקידוד UTF-8, ‏`Version:0.9` (נוצר ב-`windowsHtmlToSystem` ב-super_clipboard).
- פורמט רשום בשם `text/html` (אותו HTML ב-UTF-16).
- **אין** RTF, אין פורמט פרטי של Office/Word, אין `SourceURL`, אין `<meta name=Generator>` ואין סגנונות `mso-`.

דוגמה להעתקה של שתי שורות (גופן וגודל ברירת המחדל). את התוצאה שחזרתי מהקוד ולא לכדתי אותה מ-Windows:
```
Version:0.9
StartHTML:00000097
EndHTML:00000450
StartFragment:00000132
EndFragment:00000414
<html><body>
<!--StartFragment --><div dir="rtl" style="font-family: FrankRuhlCLM; font-size: 25.0px; direction: rtl;">בראשית ברא אלהים את השמים ואת הארץ.</div><span dir="rtl" style="font-family: FrankRuhlCLM; font-size: 25.0px; direction: rtl;">והארץ היתה תהו ובהו</span><!--EndFragment-->
</body>
</html>
```
"ללא עיצוב" (`plainTextOnly`, ‏#1299) כותב רק `CF_UNICODETEXT`.

**2. איך וורד מחליט לאיזו קטגוריה שייכת ההדבקה**
התיעוד הרשמי של מאפייני Word.Options ‏(VBA-Docs):
- `PasteFormatFromExternalSource` = ‏**Pasting from other programs**: ‏"when text is copied from an external source, such as a webpage".
  https://learn.microsoft.com/en-us/office/vba/api/word.options.pasteformatfromexternalsource
- `PasteFormatBetweenDocuments` = ‏"when text is copied from another Microsoft Office Word document".
  https://learn.microsoft.com/en-us/office/vba/api/word.options.pasteformatbetweendocuments
- מאמר העזרה של ההגדרות: https://support.microsoft.com/office/control-the-formatting-when-you-paste-text-20156a41-520e-48a6-8680-fb9ce15bf3d6
- לפי אותו מאמר, "מיזוג עיצוב" (Merge Formatting) משמיט את רוב העיצוב הישיר ומשאיר רק הדגשות (מודגש, נטוי) שחלות על חלק מהבחירה.

מסמך "בין מסמכים" מוגדר אצלם כמסמך Word אחר, ודף אינטרנט מובא כדוגמה ל"תוכנה אחרת". **לא מצאתי מקור רשמי** שמסביר לפי אילו פורמטים בלוח וורד מזהה את המקור. אוצריא לא כותבת אף פורמט של Word, ולכן לפי ההגדרות האלה ההדבקה ממנה היא "מתוכנה אחרת".

**3. השוואה לדפדפן (Chromium, ‏`ui/base/clipboard/clipboard_win.cc` ו-`clipboard_util_win.cc`)**
- `WriteText` כותב `CF_UNICODETEXT`.
- `WriteHTML` → `HtmlToCFHtml` כותב `HTML Format` עם אותה מעטפת: ‏`Version:0.9`, ‏`<html><body>`, ‏`<!--StartFragment-->`.
- ההבדלים היחידים שמצאתי בקוד: Chrome מוסיף שורת `SourceURL:` ופורמט פנימי של כתובת המקור. RTF הוא כותב רק כשהדף מבקש זאת במפורש.

כלומר, מבחינת סוג הנתונים בלוח, אוצריא ודפדפן זהים. לא מצאתי הבדל מתועד שיגרום לוורד להתייחס לאוצריא כ"מסמך אחר".

**4. מסקנה והמלצה**
- אין תיקון רשמי ומתועד לעשות באוצריא. גם לא מצאתי פורמט או סימון מתועד שגורם לוורד לסווג מקור כ"תוכנה אחרת", כי לפי התיעוד אוצריא כבר כזו.
- הסרת ה-HTML הייתה פוגעת בכל מי שרוצה העתקה מעוצבת. העתקה ללא עיצוב כבר קיימת: קיצור "ללא עיצוב" באוצריא, או Ctrl+Shift+V ‏/ "שמור טקסט בלבד" בוורד.
- הסבר אפשרי לתלונה, שלא נבדק כי אין כאן Word: ההגדרה "בעיצוב הקיים" היא כנראה "מיזוג עיצוב". מכיוון שהעיצוב שלנו נמצא על כל השורה, אפשר שוורד שומר עליו בחלקו. כדי לדעת בוודאות צריך לבדוק על מחשב עם Word: להגדיר "הדבקה מתוכנות אחרות" = "שמור טקסט בלבד", להעתיק מאוצריא ולהדביק ב-Ctrl+V, ולהשוות להעתקה מ-Chrome. אם וורד עדיין שומר את העיצוב רק מאוצריא, יש באמת הבדל שכדאי לחקור (אפשר לראות את הפורמטים בלוח עם כלי כמו InsideClipboard). אחרת – אפשר לסגור עם הפניה ל-Ctrl+Shift+V ולקיצור "ללא עיצוב".
