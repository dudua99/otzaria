READY
צילומים אמיתיים (Linux, Xvfb, ספרייה v44, חלון 1400x900): qa-shots/oldvectors0101-real @ a092cb490 ו-qa-shots/enrest0101-real @ 75b54e4d0. BODY.md = שני סעיפי "צילומים מהאפליקציה": הראשון לגוף ה-PR של fix/old-vectors-text-0101 (במקום REAL SHOTS NEEDED), השני ל-#8740.
לפני = dev d568bacbf. אחרי: (1) fix/old-vectors-text-0101 @ cee440ad6 כמות שהוא (על אותו dev). (2) 58a89a1d6 ad192263e b6c593ad0 60bc48b3b ב-cherry-pick נקי על dev (3a57f6bb0, מקומי בלבד). לא נדחף דבר לענפי PR.
סט OXV: לא צריך 2GB. בניתי סט אמיתי של 44KB עם הקוד של המנוע עצמו (SeforimSemanticSearch df78f24, ה-submodule של otzaria_search a4748615): בדיקה זמנית מקומית ב-segment_set/tests.rs שמתקינה release בסיס v29 לתיקייה. באפליקציה: SemanticEngine.vectorsFormat = oxv גם לפני וגם אחרי.
מה-log של עץ ה-widgets:
- לפני: בכרטיס "הנתונים עוד לא הורדו" / "The data has not been downloaded yet"; בפאנל "כדי להשתמש בחיפוש חכם יש להוריד תחילה..." / "To use Smart Search, first download...".
- אחרי: בשניהם "נתוני חיפוש חכם הם של גרסה קודמת של התוכנה..." / "The Smart Search data is from an earlier version of the app. Download it again to use Smart Search.". "הורד" נשאר.
- #8740: לפני ארבעת הטקסטים בעברית בממשק האנגלי (footer he=1, view he=1, שתי שורות היקף בעברית). אחרי: "Changes are saved for this sefer", "Regular View", "...in every workspace", "...in the current workspace only".
- בכל הצילומים הסופיים: אין snackbar, אין דיאלוג, אין טקסט אינדוקס ואין progress (הריצה הראשונה של dev עם הודעת אינדוקס הוחלפה בריצה חוזרת אחרי שהאינדקס נבנה). אין FLUTTER ERROR.
הערות:
- errors.txt מקבל בכל ריצה "Library Update Error (checkForUpdate) ... 403": הסביבה חוסמת את api.github.com. לא קשור לענפים.
- בפאנל החיפוש מופיעה השורה "תצוגה מקדימה (דיבאג) — ללא מנוע/מודל", כי זה build של debug. זה קיים גם לפני וגם אחרי.
- אחרי #8740 שם הספר בשורת ההיקף עטוף בתווי בידוד כיוון (FSI/PDI) שבאים מ-settingsText. על המסך זה נראה תקין.
- בריצה של dev היה StateError אחרי סוף הבדיקה (IndexingBloc.add אחרי close, כי הבדיקה נסגרה באמצע בניית האינדקס). זה לא קשור לצילומים.
הכלי: shots_oldvec_test.dart בענף הזה (לא נכנס לאפליקציה). REPORT.md = הסביבה וה-log המלא.
