NOT READY
NEEDS REPORT: צילומי המסך של הדוח 90d21b55-e313-4076-831b-75c452b93d47 (במנהל) — איזה דיאלוג/כרטיס בדיוק, היכן לחץ המשתמש ומה גודל החלון; ב-diagnostics: גודל החלון, DPI/scale של Windows, סוג הקלט (עכבר/מגע/עט), והאם החלון במצב מסגרת וירטואלית.
לא שוחזר. בדיקה אמיתית דרך הקוד האמיתי של FindRefDialog (upstream/dev 5d1510840, Flutter 3.50.1):
- 6 תרחישים: כותרת קצרה / כותרת ארוכה (2 שורות + נתיב ארוך + שורת "המיקום המדויק לא נמצא", כך ש-Tooltip פעיל), ריחוף עכבר מעל הכותרת עד שה-Tooltip מופיע, ואז לחיצת עכבר ב-15 נקודות (5 ברוחב × 50%/75%/90% מהגובה).
- בכל הנקודות hitTest מגיע ל-_RenderListTile, וכל לחיצה פותחת את הספר (OpenOrFocusTab). 6/6 עוברים.
- נבדקו גם: FindRefResultSubtitle (אין בו GestureDetector/InkWell), OverflowTooltipText (Tooltip לא חוסם), WindowCaptionHitTestScope (משפיע רק על שורת הכותרת של החלון, לא על מרכז הדיאלוג), חץ "גלול לסוף" (IgnorePointer כשמוסתר).
- תנאי ה-onTap (\_openingResults / !\_isCurrentSuccess / רשימה שהתחלפה) בולעים לחיצה רק בזמן טעינה — לא תלוי במיקום בכרטיס.
לכן אין סיבה שאפשר להצביע עליה בלי הצילומים, ולפי כלל NO GUESSING לא תוקן דבר.
ייתכן גם ש"שורת האיתור" אינה דיאלוג "איתור מקורות" אלא מקום אחר — הצילומים יכריעו.
בדיקת ה-probe: wip/fix-8210 @ 10462edd1 (test/find_ref/find_ref_open_result_test.dart, group 'probe 8210') — אפשר להוסיף לה את התרחיש מהצילומים.
אין ענף תיקון, אין PR.
