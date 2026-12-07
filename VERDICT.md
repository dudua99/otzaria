NOT READY
NEEDS REPORT: בדוח 86f5ce45 (#6524, Linux 0.9.98+99803) — צילום המסך אם צורף; איפה בדיוק הטקסט "מטושטש" (בספר / בתפריטים / בחלון ריחוף); תשובת המדווח ל-`fc-list | grep -i roboto`; והתגובה השלישית ב-issue (3.12 12:32Z) שלא ניתנת לקריאה מהענן.
- הדיווח הוא משפט אחד ("לפעמים מציגה תווים בעיברית מטושטשים") בלי צעדים ובלי צילום; הבוט ביקש צילום ופלט fc-list (2.12) ואין תשובה גלויה. לפי NO GUESSING לא נכתב תיקון.
- "מטושטשים" (blurry) שונה מ"ג'יבריש" של #6557 (Windows, טקסט לטיני בחלון ריחוף) — לא ברור שזו אותה תקלה.
- בדיקת קוד ב-upstream/dev (58d401138): ThemeData בלי fontFamily; ב-Linux ‏Typography.material2021 בוחר את סדרת Helsinki (fontFamily 'Roboto' ואחריה Ubuntu/Cantarell/DejaVu Sans), ואחריה AppThemeData.uiFontFamilyFallback (app_theme_data.dart:119: Segoe UI, SF Pro Text, Noto Sans Hebrew, Arial). כלומר ב-Linux הממשק אכן מתחיל ב-Roboto מהמערכת — זה תואם את השערת הבוט, אבל טשטוש עלול לנבוע גם מ-hinting/antialiasing של fontconfig, scaling שבור או רינדור תוכנה (ראה #6522), ואין דרך להכריע בלי הצילום.
- issue פתוח (עודכן 3.12), אין PR פתוח שמזכיר אותו; אין commit ב-upstream/dev שמזכיר 6524/6557/Roboto.
- לא נוצר ענף תיקון ולא נדחפה עבודה.
- המלצה: אם בצילום רק טקסט בממשק (לא בספר) משובש ו-fc-list מראה Roboto לא-סטנדרטי — לשקול קביעת fontFamily מפורש ב-Linux (למשל להעדיף Noto Sans Hebrew לעברית); אם הטקסט בספר מטושטש — לבדוק scale/hinting ולהחזיר לתור עם הממצא.
