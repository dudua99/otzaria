READY
QA בלתי תלוי ל-fix/changelog-scroll-6694 — לא נדרשו קומיטים נוספים.
ראש הענף: b412389865d9711ed490b67ccbf654e50912ad1e
כותרת PR: תיקון issue #6694 — גלילה לא חלקה ביומן השינויים
Closes #6694
נכשל-בבסיס: הבדיקה החדשה על upstream/dev — 10600 ציורי פסקאות ב-10 פריימים (1060 פסקאות); בענף עוברת (0).
סיבת שורש אומתה: db1a31381 (#946) החליף Markdown עצל ב-MarkdownBody בתוך SingleChildScrollView בלי RepaintBoundary.
התיקון מינימלי (RepaintBoundary אחד), שומר את פס הגלילה המדויק של #946. התאום ב-hebrew_update_widgets.dart מציג יומן גרסה אחת קצר — לא נדרש.
בדיקות (test/settings + flutter_markdown_plus_compatibility): ענף 1325/2 דולגו/2 נכשלו; בסיס 1324/2/3.
שתי הכשלונות המשותפות (orphan_library_service, personal_books_import_service — הרשאות כתיבה, הרצה כ-root) קיימות גם בבסיס.
dart analyze/format נקיים; ui_lint — 0 הפרות חדשות.
קונפליקטים: נקי מול upstream/dev; אין קונפליקט חדש מול 81 PR פתוחים.
issue פתוח, אין PR אחר שמכסה אותו. אין הגדרה חדשה.
אין שינוי חזותי — אין צורך בצילומים. מומלץ לאשר תחושת גלילה במכשיר אנדרואיד חלש.
Flutter 3.50.1 (גרסת ה-CI הנוכחית).
