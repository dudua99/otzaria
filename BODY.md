READY (check, no code): ב-dev, Ctrl+C ו-Ctrl+P עובדים ב-PDF על Windows אמיתי אחרי בחירה בגרירת עכבר.
dev d568bacbf, windows-latest, build debug של האפליקציה האמיתית, ריצה 53207428006 (finished ok, errors.txt ריק).
המקשים נשלחו ב-SendInput עם קוד הסריקה (MapVirtualKeyW), כמו מקלדת אמיתית. כל אירוע מקלדת ש-Flutter קיבל נרשם ביומן.
- Ctrl+F (ביקורת): הפוקוס עבר לשדה החיפוש בחלונית (editable=true). הכלי עובד.
- בחירה בגרירה אמיתית: "Page 57 alpha bravo charlie delt".
- Ctrl+C: הלוח קיבל בדיוק את הטקסט הנבחר. שוב בבחירה חדשה: אותו דבר. הבחירה נשארת.
- Ctrl+P: מסך ההדפסה נפתח אחרי 723ms. ביטול מחזיר לעמוד 57.
למה winpdfrx0101 לא הכריע: keybd_event עם קוד סריקה 0. Flutter קיבל את C כמקש פיזי לא מוכר (Key with ID 0x1600000000), ואת שחרורו כ-Alt Left. לכן Ctrl+C לא התאים לקיצור. באותה ריצה, באותה בחירה, הכלי הישן השאיר בלוח "empty" והכלי החדש העתיק. זו בעיה של הכלי, לא של האפליקציה.
Harness (לא ל-PR): wip/fix-pdfctrlc0101 @ c36a70f6d ‏(integration_test/wpdfctrl, tool/wpdfctrl, .github/workflows/tmp_pdfctrlc0101.yml). אפשר להשתמש בו לבדיקות מקשים אחרות: pressKey ב-common.dart.
log.txt והצילומים כאן, ב-shots/.
צריך למחוק (המחיקה מכאן נחסמה על ידי הפרוקסי): tmp/pdfctrlc0101-run1, tmp/pdfctrlc0101-out-53207428006.
אין קוד, אין PR, אין תגובות.
