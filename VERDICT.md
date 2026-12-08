NOT READY
NEEDS REPORTER: נתוני הדוח לא עונים על אף אחת מהשאלות, ואין תקלה שאפשר לשחזר.
- בדוח 2411943e: גרסה 0.9.98+99803, ספרייה v38, 7 לשוניות (PdfBookTab ×3, TextBookTab ×2, CombinedTab, ToolTab); הלשונית הפעילה היא PDF "יבמות" (לא ברכות); readers=[{kind:pdf}] בלי מספר עמוד ובלי layoutMode.
- אין שורות [PageConverter] או PDF anchor. errors.txt מכיל רק כשלי api.github.com וחריגת Flutter אחת בלחיצה ארוכה במגע (selectable_region.dart:2187), שלא קשורה ל-PDF.
- המדווח לא ענה (אין contactLog). השאלות מ-prbody/6711-fix (איך נפתח, פורמט הבבלי, מה מציג סרגל העמוד, צילום) עדיין פתוחות.
- מאז גרסת הדיווח השתנה ב-upstream קוד מעבר העמודים והפס הנראה ב-PDF (31cd03db6, aa93d5003, bfe2c81aa, #6638), כך שייתכן שהתקלה כבר לא קיימת. אין issue/PR אחר ל-#6711, ובסיס הבדיקה הוא upstream/dev @ 69bdf99ca.
- לפי כלל NO GUESSING לא נוצר ענף.
המלצה: לשלוח למדווח את 5 השאלות מ-prbody/6711-fix ולבקש לבדוק בגרסה עדכנית.
