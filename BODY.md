# win8734 — חמשת ה-PRs הפתוחים על Windows אמיתי

הסביבה: windows-latest ב-Actions של הפורק, Flutter 3.50.4, מסך 1024x768, בלי ספרייה (תיקיית נתונים ריקה).
השיטה: harness שרץ **בתוך האפליקציה האמיתית** (`flutter build windows --debug -t ...`, ה-binding האמיתי), כמו ה-harness של shots7883 בלינוקס. לכן החלון השני הוא חלון Windows אמיתי, וההקלדה היא הקלדה אמיתית של Windows (SendInput עם KEYEVENTF_UNICODE, תו אחר תו, ו-Enter אמיתי).
לפני = dev ‏0f5df3b1c4. אחרי = אותו dev עם ה-PR ממוזג (המיזוג נקי בכל הארבעה), כל צד בריצה נפרדת על תיקיית נתונים נקייה.
ריצות: 53188901311 (כל הארבעה), 53191450301 (שוב 8730 ו-8729, עם רישום חי של ההיסטוריה ובדיקת ההודעה). הכלים: wip/fix-win8734 @ 1758f7f18 (integration_test/w8734, tool/w8734, .github/workflows/tmp_win8734.yml).

## #8734 — תוסף פתוח בשני חלונות: השבתה ומחיקה
התוסף: docs/plugin-sdk/examples/design-gallery ארוז כ-.otzplugin (רק בעותק הארוז: minAppVersion 0.9.98 ו-ui.setFullscreen -> ui.showMessage, כמו ב-shots7883). כרטיסייה של התוסף בחלון הראשי, ועוד אחת בחלון שני (WindowOpener).
- **השבתה (המתג, togglePluginEnabled):** עם ה-PR יש דיאלוג אחד בלבד בכל האפליקציה, "כרטיסיות פתוחות", ובו שתי הכרטיסיות. אחרי "המשך" הכרטיסייה נסגרה בשני החלונות, ו-savedEnabled=false. ב-dev אין אזהרה, והכרטיסיות נשארות בשני החלונות עם "התוסף מושבת".
- **מחיקה (showDeletePluginDialog):** עם ה-PR יש דיאלוג אחד, "למחוק את התוסף?", ובו גם שורות הכרטיסיות שייסגרו. אחרי "מחק" לא נפתח דיאלוג נוסף, התוסף נמחק, והכרטיסייה נסגרה בשני החלונות. ב-dev יש אותו דיאלוג בלי שורות הכרטיסיות, וגם שם שתי הכרטיסיות נסגרות.
- errors.txt ריק בשני הצדדים.

| | dev | עם #8734 |
|---|---|---|
| שני חלונות | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8734_0_two_windows.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8734_0_two_windows.png) |
| השבתה | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8734_1_disable_warning.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8734_1_disable_warning.png) |
| אחרי ההשבתה | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8734_2_after_disable.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8734_2_after_disable.png) |
| דיאלוג המחיקה | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8734_3_delete_dialog.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8734_3_delete_dialog.png) |
| אחרי המחיקה | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8734_4_after_delete.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8734_4_after_delete.png) |

לא נבדק כאן: מצב בטוח, והודעה של שינויים שלא נשמרו (ui.setUnsavedChanges) על Windows.

## #8735 — הפעלה בלי ספרייה
הספרייה: C:\Users\runneradmin\AppData\Roaming\otzaria\books, שלא קיימת. "ברכות" הוקלד בשדה של לשונית החיפוש ו-Enter. "26" הוקלד בגימטריה.

| מקום | dev | עם #8735 |
|---|---|---|
| חיפוש | "אירעה שגיאה בעת החיפוש", ו-errors.txt מקבל "Bad state: seforim.db not found" | "לא נמצאה ספרייה", ו-errors.txt ריק |
| תיקון קוראים | "שגיאה בטעינת התיקון: Exception: Book not found: בראשית" | "לא נמצאה ספרייה" |
| שמור וזכור | "שגיאה בטעינת הנתונים" | "לא נמצאה ספרייה" |
| גימטריה 26 | "לא נמצאו תוצאות" | "לא נמצאה ספרייה" |

| | dev | עם #8735 |
|---|---|---|
| חיפוש | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8735_1_search.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8735_1_search.png) |
| תיקון קוראים | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8735_tikkun_korim.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8735_tikkun_korim.png) |
| שמור וזכור | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8735_shamor_zachor.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8735_shamor_zachor.png) |
| גימטריה | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8735_gematria.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8735_gematria.png) |

## #8730 — מעבר שולחן וההיסטוריה
בשולחן א יש טאב חיפוש "מקורבדיקה", ובשולחן ב טאב חיפוש "יעדבדיקה". המעבר הוא אותו SwitchToWorkspace שהתפריט שולח, עם FlushHistory לפני כל מעבר, כמו כשהתפריט נפתח. כל שינוי של שתי הרשומות נרשם ברגע שההיסטוריה נפלטה.
- **dev:** במעבר הראשון א->ב הרשומה נשארה נכונה: הלכידה השגויה ממתינה, והלכידה הבאה בשם ב מחליפה אותה לפני הכתיבה. במעבר ב->א->ב נרשמו שתי רשומות שגויות, בזמן שהשולחן הפעיל היה ב: "יעדבדיקה" (טאב של ב) נרשם בשם "שולחן עבודה 1", ו-"מקורבדיקה" (טאב של א) נרשם בשם "שולחן ב". בסוף הריצה "מקורבדיקה" נשאר בהיסטוריה בשם "שולחן ב".
- **עם #8730:** בכל שלושת השלבים (אחרי א->ב, אחרי מעבר טאב בתוך ב, אחרי ב->א->ב) "יעדבדיקה" רשום בשם ב ו-"מקורבדיקה" בשם א. לא נפלטה אף רשומה בשם הלא נכון.

## #8729 — מילה בשדה "מעבר לתאריך"
לוח השנה, הקלדה אמיתית ואז Enter. היום הוא כ"ג בטבת ה'תשפ"ז.

| קלט | dev: התאריך שנבחר | עם #8729 |
|---|---|---|
| אחד ניסן | י"ג בניסן תשפ"ז | לא זז, "לא הצלחנו לפרש את התאריך." |
| חג ניסן / זה ניסן / בא ניסן | י"א / י"ב / ג' בניסן | לא זז |
| טוב אדר | י"ז באדר | לא זז |
| אב אב | ג' באב | לא זז |
| ו ניסן הבא / ו ניסן הזה | לא זז (שנת 5003 / 5012 מחוץ לטווח של החלון) | לא זז |
| ו ניסן זה | ו' בניסן ה'תשי"ב (5712) | לא זז |
| ט"ו ניסן, ח"י אלול, חי אלול, כ"ה אדר ב תשפ"ד, ו ניסן תש"ף, ו ניסן פו | 15/1/5787, 18/6/5787, 18/6/5787, 25/13/5784, 6/1/5780, 6/1/5786 | זהה ל-dev |

ההודעה מוצגת על המסך (צילום 0 עם ה-PR). בטבלה של גוף ה-PR, "ו ניסן הבא" ב-dev היא שנת 5003. זה מה שהפענוח מחזיר, אבל באפליקציה התאריך מחוץ לטווח ולכן הלוח לא קופץ.

| | dev | עם #8729 |
|---|---|---|
| אחד ניסן | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8729_0.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8729_0.png) |
| ו ניסן הבא | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8729_6.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8729_6.png) |
| ו ניסן זה | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/dev_8729_8.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/6b8cbcefc184ec2e8226d021685f1364e94395b2/pr_8729_8.png) |

## #8731 — לא נבדק
הבדיקה צריכה ספרייה עם שמואל א/ב (ספר מקרא מחולק) ומפרשים ככרטיסים בתוך הטקסט. על ה-runner אין ספרייה, והורדה של ספרייה מלאה (כמה GB) לא נעשתה בריצה הזו. השינוי הוא סינון `depth == 0` של הודעות הגלילה, בלי קוד שתלוי בפלטפורמה. אם רוצים לבדוק גם אותו על Windows, צריך שורה נפרדת שמורידה את הספרייה על ה-runner.

## ענפים זמניים
לא נמחקו. המחיקה נדחתה כאן: git push --delete נכשל, וה-API החזיר HTTP 403. **צריך למחוק ידנית:**
- tmp/win8734-out-53188901311-8729-dev
- tmp/win8734-out-53188901311-8729-pr
- tmp/win8734-out-53188901311-8730-dev
- tmp/win8734-out-53188901311-8730-pr
- tmp/win8734-out-53188901311-8734-dev
- tmp/win8734-out-53188901311-8734-pr
- tmp/win8734-out-53188901311-8735-dev
- tmp/win8734-out-53188901311-8735-pr
- tmp/win8734-out-53191450301-8729-dev
- tmp/win8734-out-53191450301-8729-pr
- tmp/win8734-out-53191450301-8730-dev
- tmp/win8734-out-53191450301-8730-pr
- tmp/win8734-run1
- tmp/win8734-run2

קובץ ה-workflow נמצא רק בענפים האלה וב-wip/fix-win8734. הצילומים נמצאים ב-qa-shots/win8734 @ 6b8cbcefc184ec2e8226d021685f1364e94395b2.
