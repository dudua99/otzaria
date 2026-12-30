DONE

# dlverify30shots: צילומים אמיתיים ל-dlverify30 (#8508)

## סביבה
- Ubuntu 24.04.5 LTS native, x86_64, nproc 4, 15 GB. Flutter 3.50.1, rustc 1.101.0, clang-14, WPE SDK 2.48.7 (sha256 נבדק) + libicu72/libavif15/libdav1d6 מ-lunar + libjpeg.so.62 (libjpeg-turbo 2.1.5), לפי notes/linuxshots/SHOTS.md.
- Xvfb :99 1920x1080, openbox, LANG/LC_ALL=he_IL.UTF-8, LANGUAGE=he, RUST_BACKTRACE unset. Debug build. חלון 1280x800, DPR 1.0.
- סרגל הניווט בעברית בכל הרצה (rail "ספרייה"=1, "חיפוש"=1, "הגדרות"=1 ב-log).
- בלי ספרייה: ~/.local/share/otzaria וקובצי ההורדה ב-/tmp/otzaria_* נמחקו לפני כל הרצה.

## קוד
- BEFORE: upstream/dev bcaafd11b.
- AFTER: fix/download-verify-progress-3012 @ be97821a7 (שני קומיטים ישירות על bcaafd11b).
- ה-harness (integration_test/shots_dlverify30_test.dart) מקומי בלבד, לא נכנס לשום ענף של האפליקציה. הוא מצורף כאן.

## איך ההורדה רצה בלי GitHub
- ב-harness בלבד: HttpOverrides.global מחזיר HttpClient עוטף שמפנה כל בקשה ל-api.github.com / github.com (ועוד שלושה hosts של GitHub) אל http://127.0.0.1:8765/<host><path>. שאר ה-hosts לא נגעו.
- server.py (מצורף) מגיש: releases/latest של SeforimLibrary עם seforim-schema7.db.zst.manifest.json + part-000 + part-001, את המניפסט (sha256 אמיתיים של הקבצים), part-000 = 1,992,294,400 בתים (כמו ב-release האמיתי), part-001 = 60,000,000, קטלוג 6,000,000, מילון 3,000,000 (API של המילון מחזיר 404, והאפליקציה עוברת לכתובת latest כרגיל). תמיכה ב-HEAD ו-Range, מוגבל ל-60MB/s לכל השרת.
- התוכן אקראי, ולכן החילוץ נכשל אחרי ההורדה ("הורדת הספרייה נכשלה"). זה אחרי כל הצילומים, ולא קשור לתיקון.
- המסלול באפליקציה אמיתי: מסך "לא נמצאה ספריית ספרים" > "בחר מיקום או הורד ספרייה" > דיאלוג ההגדרה (ברירת מחדל: הורדת הספרייה ל-/root/.local/share/otzaria) > "אישור".

## קבצים (qa-shots/dlverify30-real @ f93e11ff9f389181bf383ac397953b298c9fa242)
- https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/before_setup.png (1280x800), https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/after_setup.png
- https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/before_downloading.png (1280x800), https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/after_downloading.png: 45%, "נותרו כדקה ו-20 שניות" בשניהם
- https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/before_verify_3s.png, https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/after_verify_3s.png: 3 שניות אחרי סוף part-000
- https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/before_verify_10s.png, https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/after_verify_10s.png
- https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/before_verify_18s.png, https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/after_verify_18s.png
- https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/verify_3s_after_before.png, https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/verify_18s_after_before.png, https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/downloading_after_before.png (2560x800, אחרי משמאל, לפני מימין)
- https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/verify_3s_crop_after_before.png, https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/verify_18s_crop_after_before.png (1200x320: אזור הדיאלוג x 340..940, y 240..560; אחרי משמאל)
- https://raw.githubusercontent.com/dudua99/otzaria/f93e11ff9f389181bf383ac397953b298c9fa242/after_verify_3s_18s_crop.png (1200x320: אחרי, 3 שניות משמאל ו-18 שניות מימין: הזמן ירד)

## מה רואים (מה-log, לא מהתמונות)
### לפני (bcaafd11b)
- הורדה: t=4.7 "נותרו כדקה ו-30 שניות" ... t=30.0 "נותרה כדקה" (85%).
- part-000 הסתיים ב-t=33.9 (פס 0.9665 = 96%). מכאן ועד t=64.6 (30.7 שניות) הדיאלוג לא משתנה בכלל: "מוריד את ספריית אוצריא / 1900.0 MB מתוך 1965.8 MB / נותרה כדקה | 96%".
- pre-shot verify_3s / verify_10s / verify_18s: אותו טקסט בדיוק. compare AE before_verify_3s מול before_verify_18s = 0 (מסך קפוא).
- t=64.6 מתחיל part-001.
### אחרי (be97821a7)
- הורדה: t=5.0 "נותרו כדקה ו-30 שניות" ... t=28.6 "נותרה כדקה" (81%).
- part-000 הסתיים ב-t=33.9. מיד: "מוריד את ספריית אוצריא / 1900.0 MB מתוך 1965.8 MB / מאמת את הקובץ… / נותרה כדקה | 96%".
- t=48.5 "מאמת את הקובץ… / נותרו כ-55 שניות", t=56.6 "מאמת את הקובץ… / נותרו כ-50 שניות".
- t=60.9 מתחיל part-001 (אימות 26.9 שניות), השורה "מאמת" נעלמת והזמן ממשיך ("נותרו כ-50 שניות").
- compare AE after_verify_3s מול after_verify_18s = 612 (הזמן השתנה). לפני מול אחרי ב-verify_3s: AE 36966, ב-verify_18s: AE 37113, באזור 560x294+360+253 = הדיאלוג (שורה נוספת).
- downloading: AE 1571 בלבד (אותו טקסט; הבדל של אנימציה/פיקסלים).

## הערות
1. הזמן יורד, אבל לאט מהשעון: 27 שניות של אימות הורידו כ-10 שניות מהמוצג. ה"דקה" היא בעיקר החילוץ המתוכנן (שלב החילוץ הציג "נותרו כ-50 שניות"), והאימות הוערך בקצב ברירת המחדל של שלב hash, מהיר מהמציאות כאן (debug build, Dart sha256 + צירוף טווחים). זה לא קיפאון. לא בדקתי ב-release/AOT.
2. הרצה ראשונה בקצב בלי הגבלה (כ-110MB/s, part-000 ב-17 שניות): ה-ETA עוד לא "התחמם" כש-part-000 נגמר. לפני: "מחשב את הזמן הנותר…" קפוא 28.8 שניות. אחרי: "מאמת את הקובץ…" בלי זמן 28.3 שניות. שם התיקון מראה רק את התווית. ה-logs מצורפים (log_*_17s_run.txt). בהורדה אמיתית (דקות) הקצב חם הרבה לפני 73%.
3. בהרצה מוקדמת (שלא נשמרה) ה-harness רשם UNHANDLED connectionFactory= (attached_update_fetcher, לא קשור להורדה). מאז העוטף מעביר אותו הלאה, ואין UNHANDLED ב-logs המצורפים.

## מה לא הלך לפי התוכנית
- הרצה ראשונה: סיור הפתיחה כיסה את המסך והדיאלוג לא נפתח. ה-harness מדלג עכשיו על הסיור ("דלג — אגלה לבד").
- הגבלת הקצב בשרת לא עבדה בהתחלה (קרדיט שנצבר מזמן ההפעלה). תוקן ל-leaky bucket.
- הרצת BEFORE אחת השתמשה בקבצים שנשארו ב-/tmp/otzaria_* מהרצה קודמת ודילגה על ההורדה. מאז run.sh מוחק אותם.
- הרצת BEFORE אחת התחילה בטעות על ענף התיקון ונעצרה לפני ההורדה. הסופית רצה על bcaafd11b (git log -1 = bcaafd11b).
- אין FLUTTER ERROR באף הרצה סופית.

## קבצים מצורפים בענף הזה
log_before.txt / log_after.txt (ההרצות הסופיות, 60MB/s), log_*_17s_run.txt, watch_*.log, server_*.log, shots_dlverify30_test.dart, server.py, watch.sh, run.sh.

## watch.log
```
06:18:56 watching /tmp/w/shots_before
06:19:20.663 captured setup wid=8388611 size=1280x800
06:19:37.417 captured downloading wid=8388611 size=1280x800
06:19:58.071 captured verify_3s wid=8388611 size=1280x800
06:20:05.040 captured verify_10s wid=8388611 size=1280x800
06:20:13.175 captured verify_18s wid=8388611 size=1280x800
06:20:45 finished
06:16:43 watching /tmp/w/shots_after
06:17:07.328 captured setup wid=8388611 size=1280x800
06:17:24.089 captured downloading wid=8388611 size=1280x800
06:17:44.963 captured verify_3s wid=8388611 size=1280x800
06:17:51.840 captured verify_10s wid=8388611 size=1280x800
06:17:59.895 captured verify_18s wid=8388611 size=1280x800
06:18:28 finished
```
