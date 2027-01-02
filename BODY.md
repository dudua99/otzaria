DONE

# enpanelshots0102: צילומים אמיתיים לפאנל צורת הדף בממשק באנגלית (enpanel0101)

## סביבה
- Ubuntu 24.04.5 LTS, native, x86_64, ‏4 ליבות, 15GB. Flutter 3.50.4, Rust 1.100.1 (rustup שהיה מותקן), WPE SDK 2.48.7 ועוד libicu72, ‏libavif15 ו-libdav1d6 מ-lunar, ו-libjpeg.so.62 (libjpeg-turbo 2.1.5), לפי SHOTS.md.
- Xvfb :95 1920x1200, ‏openbox. ‏LANG/LC_ALL=he_IL.UTF-8. ‏fc-match "Noto Sans Hebrew" = NotoSansHebrew-Regular.ttf. ‏RUST_BACKTRACE unset.
- ממשק באנגלית: המבחן שולח `UpdateSettingsLanguageCode('en')` מיד אחרי העלייה. ביומן: `language=en`, וסרגל הניווט הוא Library / Find / Learn / Search / Tools / Extensions / Settings.
- ספרייה: SeforimLibrary v41-20261126162443, ‏seforim-schema7.db.zst: part-000 ‏9ab3a8f4…45f2, ‏part-001 ‏ae0cd413…91b0, והארכיון כולו f768b8f8…54ec. כל ה-sha256 נבדקו.
- אינדקס מלא שנבנה באותה מכונה מאותה ספרייה (ריצה של speed95), ו-`keyAutoUpdateIndex=false`. בכל צילום indexing-texts=0 ו-progress=0, כלומר אין כרטיס אינדוקס.
- חלון 1600x1150, ‏DPR 1.0. שולחן עבודה פעיל (`activeWorkspaceId` לא ריק). ספר: ברכות בצורת הדף, שורה 30. ההגדרות של ברכות אופסו לפני כל ריצה.
- הפאנל נפתח בלחיצה על גלגל השיניים בסרגל העליון של הקורא, ולא בקריאה ישירה לקוד.

## קוד
- לפני: ראש #8740, ‏fix/english-texts-0101 @ `60bc48b3b`.
- אחרי: fix/english-page-shape-0102 @ `01afe0832` (הבדיקה `f15e82f19` והתיקון `01afe0832`, על `60bc48b3b`).
- שום קוד של האפליקציה לא שונה. המבחן `shots_enpanel_test.dart` מקומי, והוא כאן רק לתיעוד.

## מה מוכיח כל מצב (מתוך עץ הווידג'טים, logs/<שלב>/log.txt)
1. **This Sefer:** לפני, כל כותרות הפאנל וההסברים בעברית ("הגדרות תצוגה לספר זה", "ספר זה / שולחן עבודה זה / גלובלי", "הדגש פרשנים קשורים" ועוד). אחרי, ‏"Display Settings for This Sefer", ‏"This Sefer / This Workspace / Global", ‏"Highlight Related Commentaries".
2. **This Workspace + Category:** אחרי, "Choose Category" ו-"Display Settings for This Workspace". לפני, "בחר קטגוריה" ו-"הגדרות תצוגה לשולחן עבודה זה".
3. **Right Commentary פתוח:** לפני, ‏"ללא מפרש", ‏"הכל" ורמז החיפוש "חיפוש מפרש..." בעברית. אחרי, ‏"No Commentary", ‏"All" ו-"Search commentaries...". ‏`menu check` ביומן מראה את זה לכל מחרוזת.
4. **הדיאלוג של Reset Commentaries:** אחרי, ‏"Reset Commentary Settings", ‏"Reset the commentary settings to the defaults?", ‏"Cancel" ו-"Reset". לפני, הכול בעברית.
- מה שנשאר בעברית אחרי הוא תוכן בלבד: "ברכות", ‏"תלמוד בבלי", ‏"רש"י על ברכות", ‏"תוספות על ברכות" והגופן "פרנק-רוהל". זה בדיוק מה שה-BODY של enpanel0101 אומר.
- אין `FLUTTER ERROR` באף אחת מהריצות.

## קבצים
qa-shots/enpanel0101-real @ 6ff271d32f8313791f6c1343ce9b3699735a44df
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/after_1_this_book.png (1600x1150)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/after_2_workspace_category.png (1600x1150)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/after_3_right_commentator_open.png (1600x1150)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/after_4_reset_dialog.png (1600x1150)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/before_1_this_book.png (1600x1150)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/before_2_workspace_category.png (1600x1150)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/before_3_right_commentator_open.png (1600x1150)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/before_4_reset_dialog.png (1600x1150)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/enpanel_1_this_book_before_after.png (1600x575)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/enpanel_2_workspace_category_before_after.png (1600x575)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/enpanel_3_right_commentator_open_before_after.png (1600x575)
- https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/enpanel_4_reset_dialog_before_after.png (1600x575)

התמונות המשולבות הן לפני משמאל ואחרי מימין, מוקטנות ל-50%.

## שורות מוכנות ל-BODY של ה-PR (במקום ההערה REAL SHOTS NEEDED)
## צילומים מהאפליקציה
האפליקציה האמיתית: build של Linux על Xvfb, ספרייה v41, ממשק באנגלית, חלון 1600x1150. משמאל לפני (ראש #8740 `60bc48b3b`), מימין אחרי (`01afe0832`).

**1. הפאנל בתחום "This Sefer"**
![הפאנל בתחום ספר זה, לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/enpanel_1_this_book_before_after.png)

**2. תחום "This Workspace", ושמירת המפרשים לפי קטגוריה**
![תחום שולחן עבודה ושמירה לפי קטגוריה, לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/enpanel_2_workspace_category_before_after.png)

**3. השדה "Right Commentary" פתוח**
![שדה המפרש הימני פתוח, לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/enpanel_3_right_commentator_open_before_after.png)

**4. הדיאלוג של "Reset Commentaries"**
![דיאלוג איפוס המפרשים, לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/6ff271d32f8313791f6c1343ce9b3699735a44df/enpanel_4_reset_dialog_before_after.png)

## מה לא הלך לפי התוכנית
- בריצה הראשונה HOME הוחלף, ולכן flutter לא מצא את safe.directory ואת pub-cache. תוקן בסקריפט עם PUB_CACHE, ‏CARGO_HOME ו-RUSTUP_HOME.
- בריצה השנייה הלחיצה על "ספר זה" פגעה בבורר שמירת המפרשים ("This Sefer" כבר היה מתורגם שם), ולא בבורר התצוגה. לכן מצב 1 הראה את התחום הגלובלי. הלחיצות הוגבלו לכרטיס הנכון לפי הסוג.
- בריצה השלישית היומן לא הוכיח שהשדה נפתח. נוספה בדיקה מפורשת של מחרוזות התפריט.
- התמונות כאן הן רק מהריצה האחרונה של כל שלב. שני השלבים השתמשו באותה תיקיית נתונים, וכל המצבים נקבעים בלחיצות בכל ריצה.
- לא פתחתי אף תמונה. המצב נבדק רק מתוך היומן, והגודל מתוך identify.
