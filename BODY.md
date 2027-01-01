## fresh0101f — QA עצמאי

הסקירה ‏prbody/fresh0101f-fix ‏(f831b7847) נבדקה מחדש על dev ‏1eb40eb62. המסקנה שלה נכונה: במיזוגים של 10.12 עד 20.12 לא נמצאה תקלה שבדיקה נכשלת מוכיחה.

### מה נבדק
- **סריקה מכנית משלי:** ‏583 קומיטים ב-first-parent של dev ‏(10.12 00:00Z עד 20.12 23:59Z). ‏244 מהם משנים את lib, ונוספו 38,297 שורות. ‏190 שורות מסוכנות עדיין קיימות ב-dev. הסקירה ספרה 171, וההפרש נובע מגבולות הטווח.
- **שורות שהסקירה לא הזכירה:**
  - `printing_screen.dart`: ‏`linesInRange(dataString, 0, 1).first`. הפונקציה מחזירה תמיד לפחות איבר אחד.
  - `text_book_bloc.dart`: ‏`visibleIndecies.first`, אחרי `isNotEmpty`.
  - `talmud_daf_strategy.dart`: ‏`firstWhere` בלי orElse, בתוך try/catch.
  - `semantic_result_item.dart` ו-`window_persistence.dart`: יש orElse.
  - `measurement_converter_screen.dart`: ‏`_units[...]!.first`.

  כל המקרים מוגנים.
- **מיזוג שסומן נקי, #7242:** ‏capPerGroup ו-`BackupImportMerge.mergeHistory`. התקרה זהה ל-HistoryBloc (200), ו-`historyKey` כולל את השולחן. לא נמצאה תקלה.
- **#7386 ו-#7763, שהסקירה לא קראה (חלקית):**
  - נקראו במלואם: `mirror_read_monitor.dart`, ‏`semantic_drive_files.dart`, ‏`local_source_client.dart`, ‏`atomic_text_write.dart`, ‏`native_sha256.dart`, ‏`author_biography_links.dart`, ‏`github_release_api.dart`.
  - נקרא החלק הראשון: `mirror_companion_gate.dart` ו-`semantic_mirror_update.dart`.
  - לא נמצאה תקלה שאפשר להוכיח.

### מה עדיין לא נקרא
- `companion_assets_service.dart`.
- השינויים של #7386 ב-`library_update_bloc.dart`.
- `biographies_downloader.dart` ו-`magic_dictionary_downloader.dart`.
- ההמשך של `mirror_companion_gate.dart` ושל `semantic_mirror_update.dart`.
- המיזוגים של צורת הדף הקבועה (עדיף לבדוק אותם על הראש של #8584).
