READY
צילומים אמיתיים ל-6990b (ללא שינוי קוד, ללא PR). BODY.md = ה-BODY המלא של 6990b, ושורת REAL SHOTS NEEDED הוחלפה בסעיף "לפני / אחרי (אפליקציה אמיתית, Linux)".
אפליקציה אמיתית: build של Linux (Flutter 3.50.1, Ubuntu 24.04 native, WPE 2.48.7) על Xvfb, he_IL, חלון 1600x1000, ספרייה v41 (sha256 אומתו).
לפני = upstream/dev 6f0668b34c0d; אחרי = 6 קומיטי fix/print-export-book-notes-footnotes-6990 (5a379c4cf..2edea465f) ב-cherry-pick נקי על אותו בסיס (4bd261586, מקומי בלבד).
מסלול: ספר 8470 בטאב באינדקס 36 → Ctrl+P (קיצור ההדפסה האמיתי) → מסך ההדפסה; הטווח שנבחר אוטומטית: הפרק "האלף הראשון" (שורות 35–51).
ראיה מהלוג (PrintingScreen.debugOnPrintBlocks): לפני — "יצירת אדם וחווה1ביום השישי לבריאת העולם..."; אחרי — "יצירת אדם וחווה1 – א׳ ..." + בלוק "הערות" + "1 ביום השישי...". 17 בלוקים לפני, 31 אחרי (7 הערות).
אין טוסט אינדוקס/ProgressIndicator בזמן הצילום; סרגל הניווט בעברית.
תמונות (כולן 200): qa-shots/6990-real @ a300e49d27f5
https://raw.githubusercontent.com/dudua99/otzaria/a300e49d27f5b0748c9c0f3af19ec46f63a4ca7c/crop_before.png
https://raw.githubusercontent.com/dudua99/otzaria/a300e49d27f5b0748c9c0f3af19ec46f63a4ca7c/crop_after.png
https://raw.githubusercontent.com/dudua99/otzaria/a300e49d27f5b0748c9c0f3af19ec46f63a4ca7c/before_print.png
https://raw.githubusercontent.com/dudua99/otzaria/a300e49d27f5b0748c9c0f3af19ec46f63a4ca7c/after_print.png
https://raw.githubusercontent.com/dudua99/otzaria/a300e49d27f5b0748c9c0f3af19ec46f63a4ca7c/print_before_after_crop.png (אחרי משמאל, לפני מימין)
החיתוך (1204x700 מראש עמוד התצוגה המקדימה, x=352 y=89 לפי מיקום RawImage) נקבע לפי מיקום הווידג'ט; לא צפיתי בתמונות (כלל) — כדאי מבט אחד לפני ה-PR.
Word לא צולם (אופציונלי); BODY של 6990b כבר כולל פלט טקסט לפני/אחרי.
