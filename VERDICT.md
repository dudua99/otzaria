READY
QA בלתי תלוי (T1) של test/audit-ta14c @ 711bfda5f (תוצאת היצרן prbody/ta14c-g-fix). לא נדרשו קומיטים חדשים.
כותרת הקטע: בדיקות personal_notes: הסרת כפילות במנהל ההערות
הסרה (שורה 1): "רענן" (_loadBooks) ושינוי בהערות (_scheduleSearch) עוברים באותו _invalidateSearch + _runSearch; :562 ו-:640 מכסות את שני הצדדים. 3 מוטציות (בדיקת הדור, _loadBooks בלי דור חדש, _scheduleSearch עם דור ישן) — כולן נתפסות בבדיקות שנשארו.
ספירות: test/personal_notes ‏1002/0/2 → 1001/0/2; כיסוי בהרצה חוזרת 21295 → 21297, 0 אבדו (מאשר שהפרש היצרן היה תלוי תזמון).
analyze/format נקיים; רק test/ (קובץ אחד); הקובץ לא ברשימות ה-PR הפתוחים; הענף מכיל את upstream/dev f742cba60.
