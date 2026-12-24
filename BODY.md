# btn-stall: העצירה של כ-0.7 שניות ב"מחשב חלש" היא של כלי המדידה, לא של התוכנה

אין כאן שינוי בתוכנה ואין PR. תוקן כלי המדידה (perf/action-probe-btn, fast-forward עד 68c650bb3).

## מה נראה
ביחידות btn-* נמדדה במחשב החלש (פרופיל weak: ליבה אחת, 40% ממנה) "חסימה הכי ארוכה של ה-UI" עם שני ערכים לאותה פעולה:
פתיחת איתור 96 או 802 מ"ש, פתיחת היסטוריה 113 או 835, פתיחת תוצאה 220 או 1,302 — עם אותו מספר ווידג'טים.

## מה מצאנו (בדיקה, לא ניחוש)
1. בלינוקס ה-isolate של ה-UI רץ על ה-thread הראשי של GTK, שגם מצייר את החלון.
2. בקונטיינר אין GPU: ה-raster thread מצייר בתוכנה (Mesa llvmpipe), בתוך אותה מכסת CPU של 40%.
3. בזמן העצירה ה-thread הראשי **ישן**, לא עובד: בעצירה של 812 מ"ש הוא רץ 18 מ"ש בלבד, ו-478 מ"ש מהזמן כל התהליך היה חסום ע"י המכסה. מעקב חיצוני (כל 5 מ"ש) באותו רגע: ה-thread הראשי ב-futex ב-144 מתוך 160 דגימות, וה-raster thread צרך 310 מ"ש CPU = כל המכסה.
4. ארבע מחסניות gdb שנלקחו כשה-thread הראשי היה תקוע יותר מ-250 מ"ש — כולן זהות: ציור GTK → ציור ה-FlView של Flutter (מחכה למסגרת / ל-mutex של ה-raster thread) → futex. ה-raster thread באותו רגע בתוך קוד הציור של llvmpipe.
5. ניסוי: הוצאת ה-raster thread (ו-workers של llvmpipe) מהמכסה לליבות האחרות — כמו GPU אמיתי — והעצירות נעלמות (הטבלה למטה).

GC או עבודה סינכרונית על ה-UI: לא נמצאו. בכל הדגימות במצב החדש ה-thread של ה-UI רץ בתוך הפער הארוך 1–54 מ"ש בלבד. מה שנשאר מ"חסימת ה-UI" ב-weak הוא המתנה לליבה בזמן שחלקים אחרים של התוכנה (למשל העבודה ברקע אחרי פתיחת ספר) משתמשים בה — זה אמיתי במחשב חלש, ושייך ליחידות btn-reader2 / btn-tabs2.

## לפני / אחרי בכלי (weak, אותה בנייה, ספרייה v44, 2 הפעלות × 5 דגימות; ms, חציון)
| פעולה | חסימת UI לפני → אחרי | דגימות מעל 300 | תגובה לפני → אחרי | בניית מסגרת ארוכה (אחרי) |
|---|---|---|---|---|
| פתיחת ספר טקסט | 1,254 → 261 | 10 → 3 | 2,855 → 131 | 98 |
| מעבר לשונית | 234 → 290 | 1 → 4 | 2,108 → 335 | 131 |
| חיפוש | 303 → 106 | 5 → 0 | 2,743 → 258 | 89 |
| לוח שנה, חודש הבא | 309 → 102 | 6 → 0 | 2,777 → 155 | 30 |
| פתיחת היסטוריה | 678 → 193 | 6 → 0 | 1,964 → 199 | 89 |

## מה שונה בכלי
- עמודות חדשות לכל דגימה: מה עשה ה-thread של ה-UI בפער הארוך (רץ / חיכה לליבה / חסום ע"י המכסה), זמן ה-CPU של ה-UI עצמו, בניית המסגרת הארוכה וה-raster הארוך. עלות: 5 מיקרו-שניות לכל 2 מ"ש.
- ב-weak: ה-raster thread וה-workers של llvmpipe מועברים ל-cgroup בלי מכסה בליבות 1–3 (במקום GPU). `--raster-in-quota` מחזיר את המצב הקודם.
- נוסה ונזנח: תקופת מכסה של 10 מ"ש במקום 100 — לא שיפר.

## מה זה אומר ליחידות האחרות
המספרים של weak (תגובה, תוכן, חסימת UI) ב-btn-harness, btn-reader, btn-findref, btn-launch, btn-tabs, btn-library נמדדו עם הציור בתוך המכסה: גבוהים פי 3–20, והחסימות של 0.5–2.2 שניות הן ציור. מספרים של normal וספירות בנייה לא מושפעים. מדידה חוזרת: עם perf/action-probe-btn מ-68c650bb3 ואילך.

Refs #1692

## בדיקות
- `bash -n tool/perf_probe/run_action_probe.sh`; `dart format --set-exit-if-changed` ו-`flutter analyze` על integration_test/support/action_probe.dart ו-integration_test/action_probe/ — נקי.
- הרצות: findref_test.dart (3 פעולות) לפני/אחרי, examples_test.dart (5 פעולות) לפני/אחרי, 2 הפעלות לכל צד — raw/*.tsv.
<!-- SUITE -->

## שחזור
```
git checkout origin/perf/action-probe-btn   # 68c650bb3
tool/perf_probe/setup_linux_probe_env.sh && tool/perf_probe/fetch_real_library.sh --with-index
A='open text book,switch tab,history open,search submit,calendar next month'
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/examples_test.dart --cpu weak --runs 2 --warm 4 --only "$A" --out new.tsv
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/examples_test.dart --cpu weak --runs 2 --warm 4 --only "$A" --no-build --raster-in-quota --out old.tsv
python3 tools/summ.py old.tsv new.tsv
# the stall itself: python3 tools/catch_stack.py stacks.txt 250 4 (root, gdb) while an old-mode run is going; tools/thread_trace.py <pid> trace.tsv
```
