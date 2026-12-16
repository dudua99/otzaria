NOT READY
COVERED BY #7414 (Y-PLONI, פתוח, נפתח 15.12, ראש 46d375b94 מ-15.12 12:28Z): "הסתרת הצעת מסד רשמי שטרם פורסם (מחברי זמננו)".
מה #7414 עושה: המסד הרשמי מסומן כ"פורסם" (keyPublishedOfficialLibraries) רק אחרי שנצפה מניפסט חתום ומאומת (checkOfficialOffers, חבילה לא-מקוונת חתומה, אימוץ עותק ידני). AttachedLibrariesState.shownOfficialOffers מציג רק מסד שפורסם, כך שאריח "מחברי זמננו" עם "לא ניתן להתחבר למקור העדכונים" לא מוצג כל עוד ה-manifest מחזיר 404. זה בדיוק חלק 2 של #7618 (ה-UI).
לכן לא כתבתי קוד ולא דחפתי ענף, כדי לא לשכפל PR של מתחזק.
מה #7414 לא מכסה (לידיעת הרכז, אפשר להציע ל-Y-PLONI בתגובה על #7414 ולא ב-PR נפרד):
- checkOfficialOffers ב-#7414 עדיין קורא ל-_log('official offer ...') בכל 404, כך שב-errors.txt ימשיכו להופיע רשומות "[AttachedUpdates] official offer otzaria.zmanenu failed ... HTTP 404" בכל פתיחת כרטיס ההגדרות (בדוח e4f9dcc5 היו 22). הצעה מינימלית: לא לרשום AttachedUpdateHttpException עם 404/410 בנתיב ההצעה (או לרשום פעם אחת לסשן). AttachedUpdateHttpException(statusCode) כבר קיים ב-dev (attached_update_fetcher.dart:55), אין צורך להוסיף שדה.
- הדיאלוג של הגדרת הספרייה מטופל ב-#7414 (תיבת "הורד גם את מחברי זמננו" רק למסד שפורסם).
חלק 1 של #7618 ("נדרש עוד שטח לאינדקס") כבר תוקן ב-dev ב-c9c7c76d5.
הסיבה בשורש בצד הנתונים: ל-Otzaria/zmanenu-library אין release, ולכן releases/latest/download/manifest.json מחזיר 404 לכולם. פרסום release מסיר את ה-404 במקור (עבודת המתחזקים).
נבדק על upstream/dev 2de93777c (16.12 18:34Z). לא נוספה הגדרה.
המלצה: לא לפתוח PR נפרד; לסגור את 7618z כ"מכוסה ע"י #7414", ואם רוצים את תיקון ה-log, להעלות אותו כהערה ב-#7414.
