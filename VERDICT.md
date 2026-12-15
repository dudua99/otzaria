NOT READY
ALREADY FIXED: cf3d9bfdc PR #6688 (palmoni5, "אכיפת הגנת עריכת טקסט בכל מסלולי קיצורי המקשים (#6626)", 3.12, נמצא ב-upstream/dev 8e7cad385). הבסיס הוא efa92b7d9, מ-PR #1306 (issue #1302): זיהוי עורך Quill כשדה טקסט לפי TextInputClient.
הסיבה בקוד: ShortcutHelper.isEditingText (lib/shortcuts/shortcut_helper.dart) מחזיר true כשהפוקוס בתוך State שהוא TextInputClient — וכזה הוא ה-QuillRawEditor של עורך ההערות. במצב הזה matchesShortcut ו-activatorFromShortcut (_EditingAwareShortcutActivator) חוסמים מקש בודד ו-Shift+אות. Ctrl/Alt, F1–F12 ו-Escape ממשיכים לעבוד.
אימות על upstream/dev 8e7cad385 (בדיקה מקומית, לא נדחפה): נפתח PersonalNoteEditorDialog האמיתי בתוך KeyboardShortcuts, עם הקיצור 'p' לחלונית המפרשים, והפוקוס הועבר לעורך ה-Quill. התוצאה: isEditingText=true. לחיצה על P ועל Shift+P לא הפעילה את הקיצור (toggleCommentatorsPaneNotifier=0), והדיאלוג נשאר פתוח. הבדיקה עברה.
כבר קיימת כיסוי ב-dev: test/shortcuts/keyboard_shortcuts_test.dart, הקבוצה "קיצור של מקש בודד בעורך Quill (issue #1302)".
המדווח השתמש ב-0.9.98+99803. לפי ה-triage (git_contains), הגרסה הזו לא כוללת את cf3d9bfdc, ו-dev כולל אותו.
palmoni5 (15.12 12:01Z): "כמדומה ש-Nathaniel-260 הכריע במקום אחר שקיצורים חד-מקשיים לא יעבדו בשדות קלט" — זה בדיוק מה שה-dev עושה.
המלצה לרכז: לסגור את #7373 כ-fixed ב-#6688 (ייכנס לגרסה הבאה). לא נדרש PR.
