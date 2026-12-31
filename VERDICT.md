READY
ענף: refactor/split32-c @ 49f68f606 (על upstream/dev 7c7efc06c), 3 commits, אחד לכל קובץ חדש. העברה בלבד.
- raised_markers.dart 904→337 + raised_marker_overlay.dart 574 (9d5de84c9)
- search_feedback_queue.dart 892→255 + search_feedback_disk_queue.dart 645 (85541f24c)
- search_engine_types.dart 909→507 + search_index_input_types.dart 402 (49f68f606)
שינוי שם: _queueDisk → searchFeedbackQueueDisk (פרטית → ציבורית, נשארת ב-lib/search_feedback). אין שינויי שם אחרים.
import ציבוריים: raised_markers.dart ו-search_engine_types.dart מייצאים את הקבצים החדשים; אף קורא לא השתנה.
split_check: MISSING/ADDED code רק 2 השורות של שינוי השם; names 52→52. ספירת הפניות: 21 שמות, כולם שווים.
flutter analyze נקי; format נקי; ui_lint זהה ל-dev (baseline לא השתנה). אין import חדש לחבילה כבדה (כל ה-import כבר היו בקבצים המקוריים).
CI מלא בפורק: ענף run 53009266673 מול dev run 53003773424: 5 רסיסים, אותם מספרים (dev: flaky אחד ב-library_index_life_test עבר ב-retry).
בדיקות קשורות (152 קבצים): ענף = dev = +3861 ~14 -3, אותן 3 נפילות (root).
הפעלה תחת Xvfb (ספרייה v41, בדיקה מקומית שלא נכנסה לענף): עולה, 4 ספרים נפתחים, RaisedMarkerOverlay מצויר כמו ב-dev. חריגה אחת "Cannot add new events after calling close" של IndexingBloc אחרי סוף הבדיקה מופיעה גם ב-dev (פירוק הבדיקה, לא קשור).
merge-tree: 74 PRs פתוחים — 0 קונפליקטים חדשים; מול refactor/split31-a..e, split32-a, split32-b, wip func32/speed32a/speed32b/idle32/start33: נקי.
דולג: calendar_location.dart (960, טבלת נתונים אחת, כמו ב-split32b).
באג/כפילות שנמצאו בדרך: אין.
ענף זמני tmp/split32c-probe בפורק (בשביל ה-CI) — למחוק.
