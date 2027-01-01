# libupd-3 (קטן): "Library changes notes: Bad state: No element" ב-errors.txt כשהחלון נסגר בזמן הסיור

נראה בשלב v44 (libupd0101/run-v44.txt, errors.txt בסוף הריצה), בפירוק של הבדיקה, כשסיור הפתיחה עדיין היה פעיל.
הקוד: MainWindowScreenState._tourFinished (lib/navigation/view/main_window_screen.dart:1061-1064) עושה await _tourCubit.stream.firstWhere(...). כשה-cubit נסגר לפני שהסיור הסתיים, firstWhere זורק StateError("No element"). LibraryChangesNotes.showPending (library_changes_notes.dart:97) כותב את זה ל-errors.txt.
מתי זה קורה באמת: סוגרים את החלון הראשי בזמן סיור הפתיחה, כשיש הודעת שינויי ספרייה שממתינה. עוד לא נבדק באפליקציה רגילה, רק בפירוק של הבדיקה.
