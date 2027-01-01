## צילומים מהאפליקציה

האפליקציה האמיתית: בנייה של Linux תחת Xvfb, ממשק בעברית, ערכה בהירה, חלון 1280x800, DPR 1.0, גופן Noto Sans Hebrew. תיקיית נתונים ריקה: אין seforim.db. אין צילום של ספר פרטי או הערה פרטית.
לפני = dev ‏b4e720777. אחרי = ארבעת הקומיטים של fix/no-library-state-0101b ‏(7a53c6e9e, cb050f12a, 07a4b13a1, c2e6bce0f), ב-cherry-pick נקי מעל אותו dev.
באמצע אותה ריצה הותקנה ספרייה (v44, seforim-schema7) בלי הפעלה מחדש. ההתקנה נעשתה כמו במסך ההתקנה אחרי הורדה: העתקת seforim.db לתיקיית הספרייה, ואז `NavigationBloc.refreshLibrary()` ו-`RefreshLibrary`, כמו `LibrarySetupHost.onLibraryLoaded`.

### 1. חיפוש "ברכות" בלשונית החיפוש, בלי ספרייה
ב-dev: "אירעה שגיאה בעת החיפוש" עם סמל שגיאה אדום. בענף: "לא נמצאה ספרייה" עם סמל ספרייה בצבע רגיל, כמו במסך "לא נמצאה ספריית ספרים".

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/before_search_nolib.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/after_search_nolib.png) |

### 2. כלים > תיקון קוראים בפתיחה, בלי ספרייה
ב-dev: "שגיאה בטעינת התיקון: Exception: Book not found: בראשית". בענף: "לא נמצאה ספרייה". הסמל הוא אותו סמל שגיאה בצבע רגיל, בשני המצבים, כי המסך הזה לא משתמש ב-OtzariaErrorState.

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/before_tikkun_korim_nolib.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/after_tikkun_korim_nolib.png) |

### 3. כלים > שמור וזכור בפתיחה, בלי ספרייה
ב-dev: "שגיאה בטעינת הנתונים" עם סמל שגיאה אדום. בענף: "לא נמצאה ספרייה" עם סמל ספרייה בצבע רגיל. הכפתור "נסה שוב" נשאר (ראו "להחלטת המתחזקים").

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/before_shamor_zachor_nolib.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/after_shamor_zachor_nolib.png) |

### 4. כלים > גימטריה, חיפוש 26, בלי ספרייה
ב-dev: "לא נמצאו תוצאות". בענף: "לא נמצאה ספרייה".

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/before_gematria_nolib.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/after_gematria_nolib.png) |

### אחרי התקנת הספרייה באותה ריצה, בלי הפעלה מחדש
ההודעה "לא נמצאה ספרייה" נעלמת בכל ארבעת המסכים. התמונות של dev ושל הענף זהות בפיקסלים (compare AE=0):
- חיפוש: "אינדקס החיפוש לא קיים" עם "בנה אינדקס". זה המצב הנכון אחרי התקנה בלי אינדקס.
- תיקון קוראים: נטען (עמוד 61 מתוך 245, פרשת שמות) אחרי כ-7 שניות.
- שמור וזכור: רשימת הקטגוריות (תלמוד בבלי, תנ״ך, משנה...).
- גימטריה 26: "הוגבל ל-100 תוצאות". התוצאה הראשונה: בראשית ב, ד.

| לפני (dev) | אחרי (הענף) |
|---|---|
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/before_search_lib.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/after_search_lib.png) |
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/before_tikkun_korim_lib.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/after_tikkun_korim_lib.png) |
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/before_shamor_zachor_lib.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/after_shamor_zachor_lib.png) |
| ![לפני](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/before_gematria_lib.png) | ![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/47335d5edebdbd3f87c0bf86cd4d200c0833ea1a/after_gematria_lib.png) |
