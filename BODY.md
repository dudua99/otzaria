NOT READY
ALREADY FIXED: bd3ae7a8ba06fab913006b58cda6e9ab41670f66 PR #7259 (מוזג 14.12 15:42Z, סגר את #7151 — אותה תופעה בדיוק, אותה חלונית "הגדרות תצוגת הספרים")
#7401 (sweep 15.12 D): כפתור X בחלונית "הגדרות תצוגת הספרים" (ContextOverlayPanel, main_window_screen.dart:4207) עולה על הכותרת.
הסיבה בקוד: לפני bd3ae7a8 הכותרת ישבה במרכז Stack בלי שמירת מקום לכפתור. ב-dev ‏_buildTitleBar (context_overlay_panel.dart:292-305) מרפד את הכותרת ב-kMinInteractiveDimension (48) משני הצדדים + textAlign.center, והכפתור (AppIconButtonSize.medium, צלע 36 / 32 קומפקטי) נכנס בריפוד.
הוכחה (flutter 3.50.1, upstream/dev 1b20b6096): בדיקת אימות זמנית עם הכותרת המדויקת, TargetPlatform.windows, רוחב 200/260/320/400, צפיפות רגילה וקומפקטית:
- ב-dev: 8/8 עוברות (+ context_overlay_panel_test.dart: סה"כ 25/25).
- עם context_overlay_panel.dart מ-bd3ae7a8^: 8/8 נכשלות (למשל title 26..394 × button 26..62 חופפים) — זה בדיוק הצילום בדיווח.
גרסת המדווח 0.9.99+99900 היא בנייה פנימית/מתגלגלת (לא בפבספק של dev, שהוא 0.9.98+99803); דיווחים מאותה גרסה קיימים כבר מ-9.12 ו-13.12, לפני התיקון (14.12). הצילום (כותרת בשורה אחת, X עליה) תואם קוד בלי התיקון.
המלצה: לסגור את #7401 כמתוקן ב-#7259 (bd3ae7a8), בגרסה הבאה. אין ענף ואין PR.
