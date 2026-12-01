לא נפתח PR — התקלה אינה בקוד האפליקציה.

הקישור "תרגום (בראשית טז)" בר"ן על גיטין מוביל לבראשית טז:א כי כך נקבע בנתוני הלינקר: הרשומה בקובץ הלינקר המקורי (`artifacts/Sefaria/ר_ן על גיטין.jsonl`, line_index 5) היא `target_ref: "Genesis 16"` על הטווח "בראשית טז" בלבד, בלי תרגום ובלי פסוק. האפליקציה (database_library_provider, models/links.dart, combined_book_screen) רק טוענת את היעד השמור ואינה מפרשת את המילה "תרגום".

התיקון שייך לשכבת יצירת הקשרים (LinkerToOtzaria / SeforimLibrary), כפי שפורט בתגובת yom-chadash ב-28.11.

Refs #4484
