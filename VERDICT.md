NOT READY
NEEDS REPORT: בדוח 5d195687 (diagnostics.json) — מה היה ה-scope/facets שנשלח למנוע בחיפוש החכם (ה-facet שנבחר אחרי @: ספר אישי, ספר רשמי בשם דומה, קטגוריה או מחבר), האם הספר מופיע ב-coveredFacetFilter (כלומר יש לו וקטורים — אולי מסט קהילתי), ומה החזיר המנוע ב-hasMore/totalCount/executedMode/fallbackReason לעמוד הראשון (15 תוצאות מתוך limit=30).
פרטים:
- הבוט שלח למדווח שאלות (14.12 15:28Z: מה הוקלד אחרי @, האם הותקן סט וקטורים קהילתי, דוגמאות לכותרות) — אין עדיין תשובה.
- בקוד (upstream/dev 24756171f): גודל עמוד 30 (semantic_results_bloc.dart:103); "עוד תוצאות" תלוי רק ב-response.hasMore מהמנוע (semantic_results_source.dart:170, semantic_search_results_screen.dart:175/833). כלומר 15 תוצאות בלי המשך = המנוע החזיר 15 ו-hasMore=false עבור ה-scope שנשלח; למה — תלוי ב-scope האמיתי, שאינו זמין לי.
- ספר אישי בלי וקטורים אמור להידחות כ-unsupportedScope (search_dialog.dart ~1460–1512, semantic_mode_gate.dart) — לכן או שהספר מכוסה, או ש-@ נפתר למשהו אחר. ניחוש בין האפשרויות אסור לפי הכללים.
- בקשת הפיצ'ר (יצירת וקטורים לספרים אישיים מתוך התוכנה) — נושא נפרד, דורש החלטת מתחזקים; לא טופל.
אין ענף קוד, אין שינוי.
