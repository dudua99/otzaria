NOT READY
OWNER/DESIGNER DECISION: אין באג — כל כפתורי ההעתקה בתוצאות החיפוש כבר נותנים את המשוב הקיים של האפליקציה; "וי" על הכפתור הוא עיצוב חדש (החלטה של Nathaniel-260).
בדיקה על upstream/dev @ 2e78cbd90 (10.12):
- כפתור ההעתקה בכרטיס תוצאה (lib/search/view/tantivy_search_results.dart:1906, onCopy → copySearchResultText ב-lib/search/utils/search_result_copy.dart:23-24) מעתיק ומציג UiSnack.show(UiSnack.textCopied) = "הטקסט הועתק ללוח" (מאז f126562b6, 13.5).
- כפתור ההעתקה בשורת תוצאה חיצונית (lib/search/view/external_result_title_row.dart:136-137) — אותו snack.
- העתקה בדיאלוג "העתקה וייצוא" (lib/search/view/search_results_export.dart:301-302, d9566e42f 3.12) — אותו snack.
- העתקה בחיפוש סמנטי (lib/semantic_search/view/semantic_search_results_screen.dart:587-601) — אותו snack.
הוכחה בפועל: בדיקת וידג'ט זמנית (לא נדחפה) על TantivySearchResults עם ה-navigatorKey האמיתי של החלון (AppWindowKeys.current.navigator): לחיצה על כפתור ההעתקה → הלוח = טקסט התוצאה, ו-find.text('הטקסט הועתק ללוח') מוצא את ההודעה. כלומר משוב קיים ועובד ב-dev; בדיקה שנכשלת על dev אי אפשר לכתוב בלי להמציא עיצוב.
אין באפליקציה דפוס קיים של החלפת אייקון ההעתקה ב-✓ (חיפוש Clipboard.setData ב-lib: 25 מופעים, כולם snack או ללא משוב בשדה טקסט). לכן ההערות ("reuse the app's existing copy-feedback pattern, no new design") — כבר מתקיימות.
לא ידוע איזה כפתור צולם (צילום 3KB שלא נפתח) — כל המועמדים כבר מציגים snack.
אפשרויות להחלטה (palmoni5 תייג את Nathaniel-260):
1. להשאיר — ה-snack הוא המשוב האחיד בכל האפליקציה; לסגור את #7068 בתגובה שכבר מופיעה הודעה.
2. עיצוב חדש: ✓ זמני על כפתור ההעתקה (~1.5 ש') במקום/בנוסף ל-snack — אם המעצב יחליט, זה שינוי קטן ב-copySearchResultText/EngineResultCard ובשורה החיצונית; כדאי אז לאחד לכל כפתורי ההעתקה באפליקציה.
אין ענף קוד, אין קומיטים (ענף fix/search-copy-feedback-7068 לא נדחף). אין הגדרה חדשה.
