READY
QA עצמאי של 7630d (worker 00-D). ענף fix/partially-loaded-diagnostics-7630, ראש 9c14c9b9e365e6bfad52c5a7cbb59bd760174c3e, ללא שינוי (לא נדחפו קומיטים).
כותרת PR: תיקון issue #7630 — partiallyLoaded באבחון רק כשיש שורה שלא נטענה
Refs #7630 (לא Closes: בעיית הגלילה עצמה פתוחה).
שורש: f4937f61b (#3574) — אומת ב-git log -S. השדה היה loadedLineFlags != null; אחרי טעינה מלאה (_onApplyFullBookContent, טעינה ללא טווח, warm-up) הרשימה נשארת מלאה ב-true.
התיקון שורה אחת ותואם ל-isContentLineLoaded (null/רשימה ריקה = טעון). partiallyLoaded נקרא רק בדיווח — אין צרכן אחר שהסתמך על המשמעות הישנה.
הבדיקה החדשה נכשלת על 48208cfd8 (Expected: false, Actual: true) ועוברת בענף.
test/app_report + test/core/diagnostics + page_shape_sync_diagnostics: ענף 620 עברו/0 נכשלו/3 דולגו; בסיס 619/1 (החדשה)/3.
analyze, format (קובץ שלם) נקיים; ui_lint --check: 0 חדשות. אין הגדרה חדשה.
התנגשויות: merge-tree נקי מול upstream/dev 48208cfd8; מבין ה-PRs הפתוחים ≥7550 רק #7682 נוגע בקובץ הבדיקה — merge-tree נקי.
אין שינוי ויזואלי — אין צורך בבדיקה חזותית מקומית.
