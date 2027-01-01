## fresh0101h: תקלות במיזוגים ל-dev מ-20.11 עד 01.12 (כל הכותבים)

לא נמצאה תקלה שבדיקה נכשלת מוכיחה. אין ענף wip/freshh-*.

### מה נקרא
- **סריקה מכנית:** בטווח יש 301 קומיטים ב-first-parent של dev. ‏225 מהם משנים את lib, ונוספו 34,384 שורות. 203 שורות מסוכנות עדיין קיימות ב-dev. נקראו בהקשר:
  - `commentary_list_base.dart` ‏`links.first` אחרי `links.isEmpty`.
  - `page_shape_screen.dart` ‏`_relevantLinks.first` אחרי `isNotEmpty`.
  - `print_preview_controller.dart` ‏`document.pages.first` אחרי `pages.isEmpty`.
  - `shamor_zachor_progress_provider.dart` ‏`indices.last` אחרי `indices.isEmpty`.
  - `text_mark_selection.dart` ‏`ranges.first` אחרי `ranges.isEmpty`.
  - `pdf_book_layout.dart` ‏`pages.first` אחרי `pages.isEmpty`.
  - `user_links_loader.dart` ‏`links.first`: הקבוצות אינן ריקות.
  - `tool_sort_mode.dart`: יש orElse.
  - `attached_library_update_service.dart` ‏`group.files.first`: קבוצה נבנית מקובץ.

  כולם מוגנים.
- **קריאה מלאה:**
  - #5648 (5fecad0d5) אדר א׳/ב׳ באירוע שנתי עברי: `_annualJewishMonth`, ‏`occursOn`, ‏`occurrenceCandidate` (יום שלא קיים בשנה מדולג), ‏fromJson מקבל רק 12 או 13.
  - #5666 (538c18747) ימי החודש בתהלים ככותרות: `monthlyCycleHeadingLabel` על 30 הכותרות האמיתיות של '30 Day Cycle' ב-v45 (ספר אחד, תהילים).
  - #5745 (c9225a307) הדגשה שמדלגת על ציוני מפרש: `_maskLinkAnchors` מחליף את הציון בתג באותו אורך, ולכן האופסטים נשמרים.
  - #5679 (0a808d679) גבולות שורות בקישור לספר מתיקייה אישית: `'\n'.allMatches(text).length + 1` מתאים ל-`split('\n')` של הקורא, גם בקובץ שמסתיים בשורה ריקה.

### מה לא נקרא
- איתור מקורות (#5611 ‏#5620 ‏#5738 ‏#5764 ‏#5765 ‏#5811): נבדקו הרבה בסבבים של 8437 ו-8486.
- PDF (#6114 ‏#5806 ‏#5870 ‏#6088).
- הדפסה, תוספים, ביצועים, UI בלבד, קריסות, תקיעות ונגישות.

<!-- SUITE -->
