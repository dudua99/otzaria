READY
ענף feat/hide-footnote-markers-4389 עודכן בדחיפה רגילה (בלי force): 0b4553ed4..752822996
קומיטים: 690e40360 revert של 9c9cacbeb; ‏e7389a487 מיזוג upstream/dev ‏(3251e1ca9); ‏752822996 התאמת בדיקה מ-dev לשדה notes.
git diff upstream/dev...HEAD --name-only: 8 קובצי lib + 2 קובצי בדיקה של ה-PR (+ התאמת הבדיקה) — אין ‎.github/‎ ואין linux/CMakeLists.txt.
קונפליקט selected_text_restore.dart: hunk אחד — dev הוסיף structuralMarkerPattern ?? _structuralMarkerElement, ה-PR עטף את rawText ב-tagFootnoteMarkers (כשציוני ההערות אינם מוסתרים). נשמרו שניהם; שאר שינויי dev בקובץ (maxMatchingLineCount) מוזגו אוטומטית.
קונפליקט סמנטי: test/text_book/reader_selection_copy_service_test.dart (חדש ב-dev) בנה רשומת SelectionLine בלי notes — נוסף notes ריק.
בדיקות (187 קבצים, -j 1, Flutter 3.50.1): ענף +2721 -3; dev ‏+2713 -3. אותם 3 כשלים בשניהם: test/support/issue6516_notes_marker_fixture.dart ו-test/widgets/smart_text/inline_parity_harness.dart (קובצי עזר בלי main שנכללו ברשימה), ו-page_shape_super_commentary_wait_test ("מפרש שמור שאינו ברשימה…") — נכשל גם ב-dev.
dart analyze: אין בעיות; dart format: 0 שונו; ui_lint: פלט זהה ל-dev.
לא נבדקו קונפליקטים מול PR-ים פתוחים אחרים (לא נדרש ב-notes/5676m.md).
אפשר להחזיר את ה-PR מטיוטה כשה-CI ירוק.
