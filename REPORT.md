DONE

# Real-app shots 7924 (headings import for a personal book stored in the DB)

Env: same machine/setup as prbody/7847-shots and prbody/7922-shots (Ubuntu 24.04 native, Flutter 3.50.1, WPE 2.48.7 + lunar libs + libjpeg62, he_IL locale, Xvfb 1920x1080 + openbox, library v41 DB + index sha-verified, RUST_BACKTRACE unset). Window 1280x800 at (0,0), DPR 1.0.
BEFORE = upstream/dev a1ec75174b27afac396722ee403d042d532c1434. AFTER = fix/headings-import-db-stored-book-7924 @ 1aba93a242f7d750def7ebef7308c9fecbaed026 (e26385c16 test + 1aba93a24 fix, directly on the same dev, checked out as is). No app code changed.
Both phases start from the same data root: everything in ~/.local/share/otzaria except books/ and index/ was snapshotted once and restored before each phase, and /root/p7924 was deleted. So no personal folder or user DB carried over from an earlier run (logged 'folders at start=[]').

## Steps (same in both phases)
1. The folder /root/p7924/ספרים אישיים contains only 'ספר בדיקה.txt' (3 lines).
2. In the library screen, `CustomFoldersBloc.add(AddCustomFolder(path))`, then `ToggleAddToDatabase(folder, true)`. These are the events custom_folders_panel.dart sends after the native folder picker and after the 'שמירת עותק עצמאי בתוכנה' confirmation. The picker is a native GTK dialog that the harness cannot drive. The log shows the folder with db=true.
3. 'כותרות.csv' written next to the book (header ספר,מבנה,כותרת,שורה,טקסט; 'סימן א' by line 2, 'סימן ב' by text).
4. Library reload with the real F5 key (refresh-book shortcut → _refreshWithPersonalFolders → RescanCustomFolders). The 'טעינה מחדש' button was not in the bar at this width. Shot 1.
5. Esc, then the book opened (TextBookTab of the library's own book 'ספר בדיקה', user book id=1), the side panel opened with the reader's own NavPanelToggleButton, and the 'כותרות' tab tapped if it exists. Shot 2.

## Result (widget tree)
| shot | BEFORE (dev) | AFTER (1aba93a24) |
|---|---|---|
| 1_after_scan | scan errors = 2; snack: 'שגיאות בסריקת התיקיות האישיות: / כותרות.csv שורה 2: הספר "ספר בדיקה" לא נמצא בספרייה האישית / כותרות.csv שורה 3: …' | scan errors = []; no error text |
| 2_book_headings | side panel open (showLeftPane=true), tabs: ניווט only, **no 'כותרות' tab**, no 'סימן' text | side panel open, **'כותרות' tab** selected, entries [סימן א, סימן ב] |

Images:
- before_1_after_scan: https://raw.githubusercontent.com/dudua99/otzaria/73adf32a64f094ba0d352da634abafa136417703/before_1_after_scan.png
- after_1_after_scan: https://raw.githubusercontent.com/dudua99/otzaria/73adf32a64f094ba0d352da634abafa136417703/after_1_after_scan.png
- before_2_book_headings: https://raw.githubusercontent.com/dudua99/otzaria/73adf32a64f094ba0d352da634abafa136417703/before_2_book_headings.png
- after_2_book_headings: https://raw.githubusercontent.com/dudua99/otzaria/73adf32a64f094ba0d352da634abafa136417703/after_2_book_headings.png

No 'אינדוקס' text, Hebrew nav labels, and 0 FLUTTER ERROR lines in both final runs.

## What did not go as planned
- CustomFoldersEvent is a 'part of' file: it is imported through custom_folders_bloc.dart.
- The 'טעינה מחדש' tooltip button is not in the library bar at 1280 px and there is no overflow button. I used the F5 shortcut, which is the same reload path.
- An earlier BEFORE probe logged 'nav button=0' (the reader toolbar was not built yet when it looked). In the final BEFORE run the button was found and tapped. The harness has a fallback (ToggleLeftPane(true), the event the button sends) that was not needed in either final run.
- A wrapper script killed itself through 'pkill -f bundle/otzaria' (its own command line matched). The phases were then re-run one at a time. Only the final runs are used.

## BEFORE log (long tooltip lists shortened)
```
phase=before paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
screen=Screen.library reload button=0 tooltips=[…]. ועליהם חונים פירושי רבותינו הראשונים והאחרונים., התלמוד [ובארמית 'הגמרא', ובלשון הלומדים 'הש"ס'] - הוא החיבור העיקרי הנושא את מסירת התורה שבעל פה לדורות. "ורב אשי הוא שחיבר הגמרא הבבלית בארץ שנער אחר שחיבר ר' יוחנן הגמרא ירושלמית בכמו מאה שנה. וענין שני הגמרות הוא פירוש דברי המשניות וביאור עמקותיה ודברים שנתחדשו בכל בית דין ובית דין מימות רבינו הקדוש ועד חיבור הגמרא." (הקדמת הרמב"ם למשנה תורה). נחתם בבבל בערך ד'ר"י. כולל את דברי רבותינו האמוראים בפירוש דברי המשנה ובירור הכרעת ההלכה, וכן בדברי הגדה, בענייני אמונה ומוסר ועבודה, מעשיהם של חכמים, ועוד. עניינו של 'תלמוד' הוא 'שימוש תלמידי חכמים' המברר את ההלכה לאמתה, והמורים הלכה מתוך משנתם - הרי אלו מבלי עולם. וכך אמרו (ב"מ לג, א) 'תָּנוּ רַבָּנַן: הָעוֹסְקִין בְּמִקְרָא – מִדָּה וְאֵינָהּ מִדָּה, בַּמִּשְׁנָה – מִדָּה וְנוֹטְלִין עָלֶיהָ שָׂכָר, בַּתַּלְמוּד – אֵין לָךְ מִדָּה גְּדוֹלָה מִזּוֹ'. ופירש רש"י 'שיתנו לב לטעמי המשנה'. ובהמשך (שם לג:) 'רַבִּי יְהוּדָה אוֹמֵר: הֱוֵי זָהִיר בַּתַּלְמוּד, שֶׁשִּׁגְגַת תַּלְמוּד עוֹלָה זָדוֹן'. ופירש רש"י: 'הוי זהיר בתלמוד - בגמרא שהוא תירוץ [טעמי] המשניות... שאילו ידעת טעם המשנה לא דמית לה מעשה הבא לידך', עיי"ש., תלמודם של אמוראי ארץ ישראל על סדר המשנה, ולשונו קצרה; נסדר על ידי רבי יוחנן. "ור' יוחנן חיבר הגמרא הירושלמית בארץ ישראל אחר חרבן הבית בקרוב שלש מאות שנה." (הקדמת הרמב"ם למשנה תורה). נערך בארץ ישראל בערך ד'קל"ה. התלמוד הירושלמי על סדר קדשים אינו בידינו. במחלוקת הירושלמי עם הבבלי הלכה בד"כ כבבלי שהוא בתרא., ברייתא שסידר רבי חייא, המביאה מדברי התנאים שלא נכללו במשנה. "ור' חייא חיבר התוספתא לבאר עניני המשנה." (הקדמת הרמב"ם למשנה תורה). נסדרו בערך ג'תתק"נ. התוספתא מסודרת לפי סדר המסכתות במשנה, ולכן היא כוללת שישה סדרים המחולקים לכ-60 מסכתות. סדר הדברים ברוב המסכתות דומה לסדר המשנה, ובמקומות רבים התוספתא משלימה את דבריה ומבארת אותם, ופעמים שהיא מביאה מסורות הפוכות והלכות שונות. במקרים רבים התוספתא מאריכה בענייני מוסר ואגדה, ומביאה 'מעשים' הנוגעים להלכות הנידונות במשנה., הספרים המורים את ההנהגה למעשה בכל תחומי החיים, הן בהתנהלות התמידית והן ביחס למקרים מיוחדים, באופן פרטי וציבורי., תשובות רבותינו על שאלות בהלכה ובכלל ענייני התורה, מימי הגאונים ועד ימינו. יחד עם ספרי ההלכה שנתחברו במשך הדורות - ספרות השו"ת היא העדות החיה על הנאמנות התמידית של כלל ישראל לדבר ה', ועל האחריות הגדולה של חכמי כל דור ודור לברר את ההלכה ולהורות את העם בשאלות הכלליות והפרטיות המתחדשות בכל דור ודור., מסורת פנימיות התורה וסתריה, המבארת רזי התורה וסתרי ההנהגה האלקית, כפי שנמסרו מדור לדור על ידי רבותינו המקובלים, מחז"ל ועד הדורות האחרונים. בין החיבורים בקבלה נמצאים ספר יצירה וספרא דצניעותא, אידרא רבה ואידרא זוטא; הזהר הקדוש עצמו המסודר על פרשיות התורה. ועל צבאו חיבורי רבותינו חכמי האמת לדורותיהם., סדרי העבודה של היחיד והציבור, תמידין כסדרם ומוספים כהלכתם: התפילות והברכות הנאמרות בימי חול בשבתות ובמועדים, באירועים פרטיים וציבוריים. עיקר נוסח התפילות והברכות נתקן על ידי אנשי כנסת הגדולה, ועליהם מה שהוסיפו חכמי ישראל לדורותיהם ומה שנתקבל במנהגי העדות והקהלות. ועמם פיוטים רבים של שבח ותפילה, כגון סליחות והושענות, זמירות שבת. וכן עבודת המועדים, כמו הגדה של פסח וספירת העומר, נטילת לולב והדלקת נר חנוכה, קריאת המגילה. [על חלק מהם נכתבו במהלך הדורות פירושים המבארים את לשונם ומראים את מקורותיהם]., ספרי רבותינו הראשונים והאחרונים בבירור עיקרי האמונה וביאור יסודות התורה, ובכללם ידיעת ה' והכרת דרכי הנהגתו, ההשגחה והבחירה, טעמי המצוות ויסודות העבודה., ספרי תלמידיו וממשיכי דרכו של רבי ישראל בעל שם טוב, בדרושי התורה ודרכי העבודה והדבקות., לימודי חובות הלבבות ותיקון הדעות והמידות, מרבותינו הראשונים ועד מחברי זמננו., לימוד יומי. ובו: חק לישראל., ספרות עזר. ובו: אנציקלופדיות, דקדוק, מילונים, שירה ופיוט, תולדות עם ישראל וחכמת הטבע והתכונה., חיבורים מימי בית שני, בענייני חכמה וקורות הימים, ובהם הספרים החיצונים [כונו 'חיצוניים' להבדילם מכתבי הקודש] וכתבי יוסף בן מתתיהו., שרת העדכונים אינו זמין ברשת זו - לחץ לנסות שוב, חזרה לתיקיה הראשית, לתיקייה העליונה, מעבר קדימה, חזרה אחורה, פתח לוח שנה, פתח דף יומי: תמורה ב, הסתר תצוגה מקדימה, הגדרות ספרייה]
folders at start=[]
add folder: scan done sawSync=false in 11857ms folders=[/root/p7924/ספרים אישיים db=false] error=null completed=null
toggle to DB: scan done sawSync=false in 11614ms folders=[/root/p7924/ספרים אישיים db=true] error=null completed=null
wrote כותרות.csv
reload button before tap=0
overflow buttons=0
reload via F5 key
reload: scan done sawSync=true in 570ms folders=[/root/p7924/ספרים אישיים db=true] error=null completed=[כותרות.csv שורה 2: הספר "ספר בדיקה" לא נמצא בספרייה האישית, כותרות.csv שורה 3: הספר "ספר בדיקה" לא נמצא בספרייה האישית]
1_after_scan: error texts=[שגיאות בסריקת התיקיות האישיות:
כותרות.csv שורה 2: הספר "ספר בדיקה" לא נמצא בספרייה האישית
כותרות.csv שורה 3: הספר "ספר בדיקה" לא נמצא בספרייה האישית]
1_after_scan: headings texts=[] tab כותרות=false
1_after_scan: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_after_scan window=1280x800
library books titled "ספר בדיקה": [id=1 user=true]
book state=TextBookLoaded lines=4
nav button=1
screen=Screen.reading showLeftPane=true tab ניווט=1 short tooltips=[…]
headings tab found=0 tab ניווט=1
2_book_headings: error texts=[]
2_book_headings: headings texts=[] tab כותרות=false
2_book_headings: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_book_headings window=1280x800
finished
```
## AFTER log
```
phase=after paths root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
screen=Screen.library reload button=0 tooltips=[…]. ועליהם חונים פירושי רבותינו הראשונים והאחרונים., התלמוד [ובארמית 'הגמרא', ובלשון הלומדים 'הש"ס'] - הוא החיבור העיקרי הנושא את מסירת התורה שבעל פה לדורות. "ורב אשי הוא שחיבר הגמרא הבבלית בארץ שנער אחר שחיבר ר' יוחנן הגמרא ירושלמית בכמו מאה שנה. וענין שני הגמרות הוא פירוש דברי המשניות וביאור עמקותיה ודברים שנתחדשו בכל בית דין ובית דין מימות רבינו הקדוש ועד חיבור הגמרא." (הקדמת הרמב"ם למשנה תורה). נחתם בבבל בערך ד'ר"י. כולל את דברי רבותינו האמוראים בפירוש דברי המשנה ובירור הכרעת ההלכה, וכן בדברי הגדה, בענייני אמונה ומוסר ועבודה, מעשיהם של חכמים, ועוד. עניינו של 'תלמוד' הוא 'שימוש תלמידי חכמים' המברר את ההלכה לאמתה, והמורים הלכה מתוך משנתם - הרי אלו מבלי עולם. וכך אמרו (ב"מ לג, א) 'תָּנוּ רַבָּנַן: הָעוֹסְקִין בְּמִקְרָא – מִדָּה וְאֵינָהּ מִדָּה, בַּמִּשְׁנָה – מִדָּה וְנוֹטְלִין עָלֶיהָ שָׂכָר, בַּתַּלְמוּד – אֵין לָךְ מִדָּה גְּדוֹלָה מִזּוֹ'. ופירש רש"י 'שיתנו לב לטעמי המשנה'. ובהמשך (שם לג:) 'רַבִּי יְהוּדָה אוֹמֵר: הֱוֵי זָהִיר בַּתַּלְמוּד, שֶׁשִּׁגְגַת תַּלְמוּד עוֹלָה זָדוֹן'. ופירש רש"י: 'הוי זהיר בתלמוד - בגמרא שהוא תירוץ [טעמי] המשניות... שאילו ידעת טעם המשנה לא דמית לה מעשה הבא לידך', עיי"ש., תלמודם של אמוראי ארץ ישראל על סדר המשנה, ולשונו קצרה; נסדר על ידי רבי יוחנן. "ור' יוחנן חיבר הגמרא הירושלמית בארץ ישראל אחר חרבן הבית בקרוב שלש מאות שנה." (הקדמת הרמב"ם למשנה תורה). נערך בארץ ישראל בערך ד'קל"ה. התלמוד הירושלמי על סדר קדשים אינו בידינו. במחלוקת הירושלמי עם הבבלי הלכה בד"כ כבבלי שהוא בתרא., ברייתא שסידר רבי חייא, המביאה מדברי התנאים שלא נכללו במשנה. "ור' חייא חיבר התוספתא לבאר עניני המשנה." (הקדמת הרמב"ם למשנה תורה). נסדרו בערך ג'תתק"נ. התוספתא מסודרת לפי סדר המסכתות במשנה, ולכן היא כוללת שישה סדרים המחולקים לכ-60 מסכתות. סדר הדברים ברוב המסכתות דומה לסדר המשנה, ובמקומות רבים התוספתא משלימה את דבריה ומבארת אותם, ופעמים שהיא מביאה מסורות הפוכות והלכות שונות. במקרים רבים התוספתא מאריכה בענייני מוסר ואגדה, ומביאה 'מעשים' הנוגעים להלכות הנידונות במשנה., הספרים המורים את ההנהגה למעשה בכל תחומי החיים, הן בהתנהלות התמידית והן ביחס למקרים מיוחדים, באופן פרטי וציבורי., תשובות רבותינו על שאלות בהלכה ובכלל ענייני התורה, מימי הגאונים ועד ימינו. יחד עם ספרי ההלכה שנתחברו במשך הדורות - ספרות השו"ת היא העדות החיה על הנאמנות התמידית של כלל ישראל לדבר ה', ועל האחריות הגדולה של חכמי כל דור ודור לברר את ההלכה ולהורות את העם בשאלות הכלליות והפרטיות המתחדשות בכל דור ודור., מסורת פנימיות התורה וסתריה, המבארת רזי התורה וסתרי ההנהגה האלקית, כפי שנמסרו מדור לדור על ידי רבותינו המקובלים, מחז"ל ועד הדורות האחרונים. בין החיבורים בקבלה נמצאים ספר יצירה וספרא דצניעותא, אידרא רבה ואידרא זוטא; הזהר הקדוש עצמו המסודר על פרשיות התורה. ועל צבאו חיבורי רבותינו חכמי האמת לדורותיהם., סדרי העבודה של היחיד והציבור, תמידין כסדרם ומוספים כהלכתם: התפילות והברכות הנאמרות בימי חול בשבתות ובמועדים, באירועים פרטיים וציבוריים. עיקר נוסח התפילות והברכות נתקן על ידי אנשי כנסת הגדולה, ועליהם מה שהוסיפו חכמי ישראל לדורותיהם ומה שנתקבל במנהגי העדות והקהלות. ועמם פיוטים רבים של שבח ותפילה, כגון סליחות והושענות, זמירות שבת. וכן עבודת המועדים, כמו הגדה של פסח וספירת העומר, נטילת לולב והדלקת נר חנוכה, קריאת המגילה. [על חלק מהם נכתבו במהלך הדורות פירושים המבארים את לשונם ומראים את מקורותיהם]., ספרי רבותינו הראשונים והאחרונים בבירור עיקרי האמונה וביאור יסודות התורה, ובכללם ידיעת ה' והכרת דרכי הנהגתו, ההשגחה והבחירה, טעמי המצוות ויסודות העבודה., ספרי תלמידיו וממשיכי דרכו של רבי ישראל בעל שם טוב, בדרושי התורה ודרכי העבודה והדבקות., לימודי חובות הלבבות ותיקון הדעות והמידות, מרבותינו הראשונים ועד מחברי זמננו., לימוד יומי. ובו: חק לישראל., ספרות עזר. ובו: אנציקלופדיות, דקדוק, מילונים, שירה ופיוט, תולדות עם ישראל וחכמת הטבע והתכונה., חיבורים מימי בית שני, בענייני חכמה וקורות הימים, ובהם הספרים החיצונים [כונו 'חיצוניים' להבדילם מכתבי הקודש] וכתבי יוסף בן מתתיהו., שרת העדכונים אינו זמין ברשת זו - לחץ לנסות שוב, חזרה לתיקיה הראשית, לתיקייה העליונה, מעבר קדימה, חזרה אחורה, פתח לוח שנה, פתח דף יומי: תמורה ב, הסתר תצוגה מקדימה, הגדרות ספרייה]
folders at start=[]
add folder: scan done sawSync=false in 11691ms folders=[/root/p7924/ספרים אישיים db=false] error=null completed=null
toggle to DB: scan done sawSync=false in 11647ms folders=[/root/p7924/ספרים אישיים db=true] error=null completed=null
wrote כותרות.csv
reload button before tap=0
overflow buttons=0
reload via F5 key
reload: scan done sawSync=true in 513ms folders=[/root/p7924/ספרים אישיים db=true] error=null completed=[]
1_after_scan: error texts=[]
1_after_scan: headings texts=[] tab כותרות=false
1_after_scan: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 1_after_scan window=1280x800
library books titled "ספר בדיקה": [id=1 user=true]
book state=TextBookLoaded lines=4
nav button=1
screen=Screen.reading showLeftPane=true tab ניווט=1 short tooltips=[…]
headings tab found=1 tab ניווט=1
2_book_headings: error texts=[]
2_book_headings: headings texts=[סימן א, סימן ב] tab כותרות=true
2_book_headings: indexing=[] nav labels [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
ready 2_book_headings window=1280x800
finished
```
## watch.log
```
17:26:02 watching /tmp/shots_before
17:27:51 captured 1_after_scan wid=8388611 size=1280x800
17:28:05 captured 2_book_headings wid=8388611 size=1280x800
17:28:06 finished
17:32:28 watching /tmp/shots_after
17:34:32 captured 1_after_scan wid=8388611 size=1280x800
17:34:49 captured 2_book_headings wid=8388611 size=1280x800
17:34:51 finished
```
## PNGs (qa-shots/7924-real @ 73adf32a64f094ba0d352da634abafa136417703)
```
after_1_after_scan.png 1280x800 90357BB
after_2_book_headings.png 1280x800 45462BB
before_1_after_scan.png 1280x800 106365BB
before_2_book_headings.png 1280x800 39224BB
```

## Harness (integration_test/shots_7924_test.dart, local only; flutter test integration_test/shots_7924_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=... --dart-define=PHASE=before|after; data-root restore script: restore everything but books/ and index/ from a snapshot, rm -rf /root/p7924)
```dart
// Local-only helper for the #7924 screenshots (never committed).
import 'dart:io';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/settings/services/custom_folders/bloc/custom_folders_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_event.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/navigation/nav_side_panel.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');
const _folderPath = '/root/p7924/ספרים אישיים';
const _bookTitle = 'ספר בדיקה';

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().isNotEmpty)
      (e.widget as RichText).text.toPlainText(),
];

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(milliseconds: 800));
  final texts = _texts().toSet().toList();
  _note('$name: error texts=${texts.where((t) => t.contains('לא נמצא') || t.contains('שגיא')).toList()}');
  _note('$name: headings texts=${texts.where((t) => t.contains('סימן')).toList()} tab כותרות=${texts.contains('כותרות')}');
  _note('$name: indexing=${texts.where((t) => t.contains('אינדוקס')).toList()} '
      'nav labels ${['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'].where(texts.contains).toList()}');
  final size = await windowManager.getSize();
  _note('ready $name window=${size.width.round()}x${size.height.round()}');
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

Future<void> _waitScan(WidgetTester tester, CustomFoldersBloc b, String what) async {
  final start = DateTime.now();
  // הסריקה מתחילה באיחור קטן; מחכים שתתחיל (עד 10 ש') ואז שתסתיים.
  var sawSync = false;
  for (var i = 0; i < 50 && !sawSync; i++) {
    sawSync = b.state.isSyncing;
    await tester.pump(const Duration(milliseconds: 200));
  }
  await _waitUntil(tester, () => !b.state.isSyncing, timeout: const Duration(minutes: 3));
  _note('$what: scan done sawSync=$sawSync in ${DateTime.now().difference(start).inMilliseconds}ms '
      'folders=${b.state.folders.map((f) => '${f.path} db=${f.addToDatabase}').toList()} '
      'error=${b.state.error} completed=${b.state.completedScan?.errors}');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('headings for a DB-stored personal book (#7924)', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    // התיקייה: ספר txt בלבד; קובץ הכותרות נוסף אחרי שהספר נשמר במסד.
    final folder = Directory(_folderPath);
    if (folder.existsSync()) folder.deleteSync(recursive: true);
    folder.createSync(recursive: true);
    File('$_folderPath/$_bookTitle.txt').writeAsStringSync(
      'הקדמה\nפרק ראשון: בו יבואר ענין הספר\nפרק שני: בו יבואר סדר הלימוד\n',
    );
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    _note('phase=$_phase paths root=${await AppPaths.getDataRootPath()} lib=$libPath');
    final home = Platform.environment['HOME'];
    if (libPath != '$home/.local/share/otzaria/books') {
      _note('ABORT: unexpected library path');
      exit(3);
    }
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    final appCtx = tester.element(find.byType(App));
    appCtx.read<TabsBloc>().add(CloseAllTabs());
    appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.library));
    await _pumpFor(tester, const Duration(seconds: 2));
    // ה-bloc חי ב-window scope: קוראים אותו מתוך מסך הספרייה.
    for (var i = 0; i < 100 && find.byTooltip('טעינה מחדש').evaluate().isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    final tips = find.byType(Tooltip).evaluate().map((e) => (e.widget as Tooltip).message).whereType<String>().toSet().toList();
    _note('screen=${appCtx.read<NavigationBloc>().state.currentScreen} reload button=${find.byTooltip('טעינה מחדש').evaluate().length} tooltips=$tips');
    CustomFoldersBloc? found;
    for (final e in find.byType(Material).evaluate()) {
      try {
        found = e.read<CustomFoldersBloc>();
        break;
      } catch (_) {}
    }
    final folders = found!;
    _note('folders at start=${folders.state.folders.map((f) => f.path).toList()}');

    // מה שהפאנל "ספרים אישיים" שולח אחרי בחירת התיקייה, ואחרי אישור
    // "שמירת עותק עצמאי בתוכנה" (custom_folders_panel.dart).
    folders.add(const AddCustomFolder(_folderPath));
    await _waitScan(tester, folders, 'add folder');
    final added = folders.state.folders.firstWhere((f) => f.path == _folderPath);
    folders.add(ToggleAddToDatabase(added, true));
    await _waitScan(tester, folders, 'toggle to DB');

    File('$_folderPath/כותרות.csv').writeAsStringSync(
      'ספר,מבנה,כותרת,שורה,טקסט\n'
      '$_bookTitle,סימנים,סימן א,2,\n'
      '$_bookTitle,סימנים,סימן ב,,פרק שני: בו יבואר סדר הלימוד\n',
    );
    _note('wrote כותרות.csv');
    await _pumpFor(tester, const Duration(seconds: 2));
    // לחצן "טעינה מחדש" במסך הספרייה (F5): סורק את התיקיות האישיות.
    _note('reload button before tap=${find.byTooltip('טעינה מחדש').evaluate().length}');
    if (find.byTooltip('טעינה מחדש').evaluate().isNotEmpty) {
      await tester.tap(find.byTooltip('טעינה מחדש').first);
    } else {
      final more = find.byIcon(FluentIcons.more_vertical_24_regular);
      _note('overflow buttons=${more.evaluate().length}');
      var tapped = false;
      for (final m in more.evaluate().toList()) {
        await tester.tap(find.byElementPredicate((e) => identical(e, m)));
        await _pumpFor(tester, const Duration(seconds: 1));
        final item = find.text('טעינה מחדש');
        if (item.evaluate().isNotEmpty) {
          _note('reload found in overflow menu');
          await tester.tap(item.last);
          tapped = true;
          break;
        }
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await _pumpFor(tester, const Duration(milliseconds: 500));
      }
      if (!tapped) {
        _note('reload via F5 key');
        await tester.sendKeyEvent(LogicalKeyboardKey.f5);
      }
    }
    await _waitScan(tester, folders, 'reload');
    final until = DateTime.now().add(const Duration(seconds: 6));
    while (DateTime.now().isBefore(until) &&
        !_texts().any((t) => t.contains('לא נמצא'))) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    await _shot(tester, '1_after_scan');

    // סוגרים הודעות ופותחים את הספר.
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await _pumpFor(tester, const Duration(seconds: 6));
    final library = await DataRepository.instance.library;
    final book = library.getAllBooks().whereType<TextBook>().where((b) => b.title == _bookTitle).toList();
    _note('library books titled "$_bookTitle": ${book.map((b) => 'id=${b.id} user=${b.isUserBook}').toList()}');
    final tab = TextBookTab(book: book.first, index: 0);
    appCtx.read<TabsBloc>().add(AddTab(tab));
    appCtx.read<NavigationBloc>().add(NavigateToScreen(Screen.reading));
    for (var i = 0; i < 60; i++) {
      await _pumpFor(tester, const Duration(milliseconds: 500));
      if (tab.bloc.state is TextBookLoaded) break;
    }
    await _pumpFor(tester, const Duration(seconds: 3));
    final st = tab.bloc.state;
    _note('book state=${st.runtimeType} lines=${st is TextBookLoaded ? st.content.length : null}');
    var headingsTab = find.text('כותרות');
    if (headingsTab.evaluate().isEmpty) {
      final nav = find.byType(NavPanelToggleButton);
      _note('nav button=${nav.evaluate().length}');
      if (nav.evaluate().isNotEmpty) {
        await tester.tap(nav.first);
        await _pumpFor(tester, const Duration(seconds: 2));
      }
      headingsTab = find.text('כותרות');
    }
    final st2 = tab.bloc.state;
    final tips2 = find.byType(Tooltip).evaluate().map((e) => (e.widget as Tooltip).message).whereType<String>().where((m) => m.length < 40).toSet().toList();
    _note('screen=${appCtx.read<NavigationBloc>().state.currentScreen} showLeftPane=${st2 is TextBookLoaded ? st2.showLeftPane : null} '
        'tab ניווט=${find.text('ניווט').evaluate().length} short tooltips=$tips2');
    if (st2 is TextBookLoaded && !st2.showLeftPane && find.byType(NavPanelToggleButton).evaluate().isEmpty) {
      _note('toggle button not in tree: ToggleLeftPane(true) (the event the button sends)');
      tab.bloc.add(const ToggleLeftPane(true));
      await _pumpFor(tester, const Duration(seconds: 2));
      headingsTab = find.text('כותרות');
    }
    _note('headings tab found=${headingsTab.evaluate().length} tab ניווט=${find.text('ניווט').evaluate().length}');
    if (headingsTab.evaluate().isNotEmpty) {
      await tester.tap(headingsTab.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    await _shot(tester, '2_book_headings');

    appCtx.read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
