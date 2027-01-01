## צילומים מהאפליקציה
צילומים מהאפליקציה האמיתית: בניית Linux (debug) על Xvfb, ממשק בעברית, ספרייה v41, שני חלונות אמיתיים של אותו תהליך (ראשי משמאל, שני מימין, 960×1000 כל אחד). התוסף: דוגמת `design-gallery` מה-SDK, ארוזה ומותקנת דרך מסך ההתקנה. לפני = dev `b4e7207779`, אחרי = הענף `fix/disabled-plugin-tabs-7883-v7` @ `71249c556` (על אותו dev).
בצילומי הדיאלוגים הכרטיסייה הפעילה בחלון הראשי היא הספר, כדי שהדיאלוג ייקרא על רקע הטקסט. כרטיסיית התוסף פתוחה גם שם, ורואים אותה בפס הכרטיסיות.

### מצב פתיחה: כרטיסייה של התוסף בשני החלונות
| לפני | אחרי |
|---|---|
| ![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/before_0_two_windows.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/after_0_two_windows.png) |

### 1. המתג "השבת": אזהרה אחת עם שתי הכרטיסיות
ב-dev אין אזהרה. ההשבתה מתבצעת מיד.

![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/after_1_disable_warning.png)

### 2. אותה אזהרה כשהתוסף דיווח על שינויים שלא נשמרו
(`ui.setUnsavedChanges` עם הודעה, במופע שבחלון הראשי)

![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/after_2_warning_unsaved.png)

### 3. דיאלוג המחיקה
| לפני | אחרי: עם שורות הכרטיסיות |
|---|---|
| ![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/before_3_delete_dialog.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/after_3_delete_dialog.png) |

### עריכה שנוספה בזמן שהאזהרה פתוחה עוצרת את הפעולה
האזהרה נפתחה בלי שינויים. בזמן שהייתה פתוחה, המופע שבחלון השני דיווח על שינוי, ואז נלחץ "המשך". הפעולה לא בוצעה, התוסף נשאר מופעל, שתי הכרטיסיות נשארו, והוצגה ההודעה.

![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/after_3b_late_edit_stopped.png)

### 4. אחרי "המשך": הכרטיסיות נסגרו בשני החלונות
| לפני: נשארות עם "התוסף מושבת" | אחרי: נסגרו בשניהם |
|---|---|
| ![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/before_4_after_disable.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/after_4_after_disable.png) |

### הפעלה מחדש
אחרי ההפעלה מחדש נפתחה כרטיסייה חדשה של התוסף, והתוסף עובד בה.

![](https://raw.githubusercontent.com/dudua99/otzaria/f86e879adcc08a273015d190bad266f864a4e58a/after_5_enabled_again.png)

## בדיקה ידנית באפליקציה האמיתית (אותה הרצה)
- ביטול באזהרה (גם בזו עם השינויים, וגם בדיאלוג המחיקה) לא שינה דבר: התוסף מופעל ומותקן, והכרטיסיות נשארו בשני החלונות.
- עריכה שנוספה בזמן שהאזהרה פתוחה: "לא בוצע, כי נוספו שינויים שלא נשמרו אחרי האזהרה: גלריית עיצוב." ההשבתה לא נשמרה.
- הסגירה רק אחרי הכתיבה: ברגע שכל חלון הסיר את הכרטיסייה, נקרא המסד, ובשני החלונות היה שם כבר `savedEnabled=false`.
- Ctrl+Shift+T (מקלדת אמיתית, xdotool) לא החזיר את כרטיסיית התוסף. כיוון שלא הייתה כרטיסייה סגורה בהיסטוריה, הקיצור פתח מחדש חלון סגור (ההתנהגות של dev), והחלון היה ריק. ביקורת חיובית באותה הרצה: ספר שהמשתמש סגר חזר עם אותו קיצור.
- הפעלה מחדש: הבחירה נשמרה, וכרטיסייה חדשה של התוסף נפתחה בלי "מושבת".
- אין אף ErrorWidget בשום צילום. השגיאה היחידה ביומן: overflow רגעי בפס הכותרת בזמן יצירת חלון שני (`custom_title_bar.dart:376`). היא מופיעה באותה צורה גם ב-dev, ולא נראית בצילומים.
