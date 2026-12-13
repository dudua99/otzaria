READY
<!-- REAL SHOTS NEEDED: תפריט לחצן ימני > מפרשים בספר טקסט עם מפרשים (בראשית), לפני/אחרי — פריט 6964s נפרד -->
QA בלתי תלוי ל-6964b (לא אני כתבתי את התיקון). לא נדרשו קומיטים.
ענף: fix/single-commentator-label-6964 @ 48500ecc74c5c6030abc08ea6dcb8ca45da66fad (2 קומיטים מעל upstream/dev 6f0668b34).
כותרת PR: תיקון issue #6964 — ניסוח ברור לפריט 'הצג בספר זה מפרש יחיד' בתפריט המפרשים. Closes #6964.
ניסוח: תואם מילה במילה את ההצעה השנייה של Bshlomecha (9.12 23:40Z) "הצג בספר זה מפרש יחיד"; הוא הציע גם "הצג מפרש יחידי" — הבחירה של הרכז, ראוי לציין ב-PR שאפשר להחליף.
אנגלית: "Show a single commentator in this book" — מתאים לכותרת תת־תפריט (בוחרים בו מפרש); עדיף על "this commentator".
כל ארבעת המקומות עודכנו (ברירת מחדל ב-commentators_menu + PDF, משולב, צורת הדף); git grep של הניסוח הישן — 0 תוצאות בכל המאגר (lib, test, integration_test, docs, tool).
settings_catalogs.g.dart: הרצת tool/generate_settings_l10n.dart לא שינתה כלום.
בדיקות: 6 קבצים + test/settings/l10n — ענף +263 −0, בסיס +263 −0. בדיקות הענף על lib של הבסיס: +94 −14 (נכשלות כמצופה).
dart analyze נקי, format ללא שינוי, ui_lint rc=0.
merge-tree מול upstream/dev נקי; 63 PRים פתוחים — אין קונפליקט חדש.
התנהגות לא השתנתה — שינוי מחרוזת בלבד, אין הגדרה חדשה.
צילומים: עדיין חסרים (פריט 6964s תפוס ע"י worker אחר).
