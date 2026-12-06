READY
QA בלתי תלוי ל-#6728. לא נדרשו קומיטים נוספים.
ענף: fix/pdf-page-map-floor-6728, ראש 972e9ad27b98e34739f514ef9be17612d8bfe639 (בדיקה 212f68a9f, תיקון 972e9ad27, מעל upstream/dev fe27a1750 העדכני).
כותרת PR: תיקון issue #6728 — מעבר מטקסט ל-PDF נפתח בעמוד של השורה ולא בעמוד הבא
Closes #6728 (ה-issue פתוח, אין תגובות ואין PR פתוח אחר עליו). #6711 לא נסגר, וזה נכון.
אומת: קובצי הבדיקה הועתקו ל-upstream/dev ונכשלו שם 7 בדיקות. בענף כולן עוברות.
שורש: נבדק עם git log -S. ה-round בא מ-420415d5d, ו-df37b3bce ו-c3c258bd9 לא שינו התנהגות. זה תיקון שורש ב-_interpolate (floor/ceil), לא עטיפה. 13 שורות, אי אפשר לקצר.
קוראים נבדקו: text_book_screen (כפתור PDF), talmud_bavli_open_format, pdf_commentators_tab_screen, pdf_chapter_outline, pdf_book_screen, book_preview_panel. אף אחד מהם לא תיקן את ה-round בעצמו. pdfTextLineRangeForPageRange עקבי עם ceil, כי טווח העמוד הוא מהשורה הראשונה שלו עד השורה הראשונה של העמוד הבא.
תאום: tocLineAtOrBefore ב-pdf_chapter_outline.dart (089dad501, palmoni5) עקף את אותו עיגול. אחרי התיקון התוצאה זהה, ולכן הוא הושאר. אפשר להסיר אותו ב-PR נפרד אם המתחזקים ירצו.
סוויטה (utils+pdf_book+text_book+database_library_provider): ענף 7362/48/1. בסיס עם קובצי הבדיקה 7356/48/7, ו-7 הכישלונות הם הבדיקות של הענף.
הכישלון בענף: page_shape_super_commentary_wait_test, לא יציב גם על הבסיס (בהרצה נפרדת: ענף 2/3 נכשלו, בסיס 3/3). לא קשור.
analyze/format נקיים. ui_lint: 0 הפרות חדשות.
קונפליקטים: merge-tree מול dev נקי. נבדקו 74 PRs פתוחים ואין קונפליקט חדש (ל-3036 ול-4790 יש קונפליקטים זהים גם מול dev).
אין הגדרה חדשה ואין שינוי חזותי.
בדיקה ידנית מומלצת עם PDF אמיתי: בשבת, לעמוד על "ואמר רבי יהושע בן לוי: בשעה שעלה משה למרום" ולעבור ל-PDF. צריך להיפתח פט. ואז מעבר חזרה ושוב ל-PDF צריך להחזיר לאותו עמוד.
