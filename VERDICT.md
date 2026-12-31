NOT READY
MAINTAINER DECISION: חיבור מכוון של PDF אישי לספר ספרייה (f3c51645d) סותר את הכלל החדש של #8565
שחזור: test/library/models/companion_pdf_personal_folder_8565_test.dart נכשל על upstream/dev aa70ad07f (wip/fix-pdf8565 @ f0cb961d7). PDF בשם "בראשית.pdf" בתיקיית הספרים האישיים, שנטען דרך FileSystemLibraryProvider האמיתי, מוחזר מ-getCompanionBook של חומש בראשית.
שני המנגנונים (פרטים ב-BODY.md):
1. ספרי PDF מתיקיית הספרים האישיים נבנים ב-file_system_library_provider.dart:300 בלי source ובלי externalLibraryId, ולכן מקבלים BookSource.official. _isSameBookSource מחשיב אותם "אותו מקור" כמו ספר הספרייה.
2. השלב הגלובלי של getCompanionBook (library.dart:200-205) מחזיר מועמד באותה כותרת מכל מדף, ובסוף גם ממקור אחר: `?? candidates.firstOrNull`.
הסתירה (ההוראה ב-notes/dec31.md: אם יש חיבור מכוון שסותר את הכלל, לעצור עם הדוגמה):
- f3c51645d (נתנאל_26, 08.2026) השאיר את הנפילה הזאת בכוונה: "כך שגם PDF אישי שהוא המלווה היחיד ממשיך להיבחר". הבדיקה 'אין מהדורה מובנית — ספר אישי בעל שם זהה כן מוחזר' ב-get_companion_book_test.dart בודקת בדיוק את המצב ש-#8565 מבקש לבטל: טקסט ברכות בבבלי ו-PDF אישי ברכות בתיקייה אחרת, והתוצאה היא ה-PDF האישי.
- 66c64b6b0 (mmichaelush, #7655): הבדיקה 'PDF יחיד במדף אחר — מוחזר' (getUnambiguousCompanionBook, לחצן איתור מקורות) מחזירה PDF בשם בראשית ממדף אחר.
- בכיוון ההפוך (PDF -> טקסט) אותו חיפוש רחב מזין את הפרשנים והקישורים של PDF אישי (pdf_commentary_panel.dart:681, pdf_commentators_tab_screen.dart, keyboard_shortcuts.dart:442). אסור לפגוע בזה.
אין קוד תיקון בענף. ההכרעה ב-BODY.md, בסעיף "להחלטת המתחזקים". ההמלצה היא אפשרות א: לצמצם רק את הכיוון טקסט -> PDF, למהדורה באותו מדף או למסכת בבלי מצורפת. ההוראה לא קיבלה דוגמה לשבירה כזו מראש, ולכן לא תיקנתי לבד.
התגובה של המתחזק לא נקראה ישירות: ה-API של התגובות חסום בסשן הזה. הכלל לקוח מ-notes/dec31.md.
בדיקה ויזואלית: לא נדרשת בשלב זה.
