NOT READY
NO GAP: every commentary surface that folds already has "הרחב/כווץ את כל המפרשים" on dev b4d907044 and in the reporter's build e34af2750; it is hidden only when no regular commentator is chosen (empty panel, or only "הערות", which does not fold) = by design.
לא נמצא פער בקוד, ולכן אין ענף תיקון ואין בדיקה נכשלת.
הכפתור המשותף CommentaryPanelToolbar (lib/book_common/view/commentary_panel_toolbar.dart:45) מופיע בחלונית הצד, בתצוגה המפוצלת, בצורת הדף ובתצוגת הדף (talmud_daf_strategy) וב-PDF (pdf_commentary_panel.dart:1465).
מתחת לטקסט (ExpansionTiles, combined_book_screen.dart:4471, showSearch:false) יש IconButton נפרד מעל הרשימה (commentary_list_base.dart:2675).
בכרטיסיית מפרשים (טקסט ו-PDF) הוא ב-CommentatorsTabTopBar (expandAll, עובר לתפריט ההצפה בסרגל צר) ויש גם קיצור מקלדת (#6836).
ברוחב צר הסרגל של החלונית שובר שורה (Wrap) ולא מסתיר כפתור.
מסך בחירת המפרשים (CommentatorsSelectionPanel / CommentatorsListView) ורשימת הקישורים (selected_line_links_view.dart) לא מתקפלים בכלל, ולכן אין בהם מה לכווץ.
הכי סביר שהמדווח פתח את הפאנל בלי מפרש נבחר ("יד יהודה - פירוש הקצר"), ואז הכפתור מוסתר. צילום המסך של הדיווח לא נגיש מכאן (otzaria.org חסום), כדאי לבדוק אותו.
החלטה אפשרית למתחזקים (לא מומשה): להציג את הכפתור מושבת במקום להסתיר אותו כשאין מפרש נבחר.
