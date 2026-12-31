READY (scout, no code)
מצאי רישוי של כל 31 קובצי הגופנים הנארזים (#8628). רק עובדות, בלי חוות דעת. נבדק על upstream/dev ‏7c7efc06c. הקבצים: TABLE.tsv (שורה לכל קובץ), ‏NAMETABLES.txt (שדות ה-name המלאים) ו-BODY.md (סיכום ורשימת החסרים).
עיקרי הממצאים:
- ל-17 הקבצים שבמאגר אין הודעה ב-NOTICES. ‏Flutter מכניס לשם רק LICENSE של חבילות, ולכן רק Mekorot, אשורית ואייקונים נכנסו.
- אין באפליקציה מסך רישיונות (אין LicensePage או LicenseRegistry ב-lib), ואין קובץ רישיון במתקין של Windows.
- ב-Frank Ruehl CLM ‏(0.121) וב-Taamey David CLM ‏(0.110) כתוב GPL גרסה 2, ואין בקבצים חריג הטמעה. שניהם מוטמעים תמיד ב-PDF: ‏Frank Ruehl בשולי העמוד של כל הדפסה (printing_footer.dart), ‏Taamey David בכותרת של הדפסת צורת הדף (daf_print.dart).
- ב-Taamey Ashkenaz, ‏Shofar, ‏Keter YG, ‏Stam Ashkenaz/Sefarad ו-Taamey Frank Taamim Fix החריג כתוב בקובץ.
- שלושה גופנים שונו באוצריא (וי"ו קטיעא, 1b4b6ecc7). הסקריפט שעשה את השינוי נמצא במאגר.
- ‏OT Vilna: "All rights reserved", ‏"Non for commercial use". הוא מוטמע בהדפסת צורת הדף.
- אוצריא אשורית: Personal Use License, ‏fsType=8.
לא הכנתי ענף קוד. רישום ב-LicenseRegistry לא היה מגיע למשתמש, כי אין מסך רישיונות והרישום לא נכנס ל-NOTICES. שלוש הדרכים האפשריות מפורטות ב-BODY תחת "להחלטת המתחזקים": מסך רישיונות, קובץ הודעות נארז, או חבילה עם LICENSE.
‏Refs #8628 (מצאי בלבד). אין PR ואין תגובות.
