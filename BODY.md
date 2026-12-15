## #5498 — תקיעה של 11 שניות ב-flushSemantics (מסך קריאה)

אין PR. מה שאפשר לתקן לפי המידע הקיים כבר ממוזג ב-upstream/dev. התקיעה עצמה לא שוחזרה, ובלי דוח חדש אין מה למדוד.

### מה כבר נעשה ב-upstream/dev
- **#5632** (a6e621457): ב-`AdaptiveSidePane` חלונית סגורה עטופה ב-`ExcludeSemantics(excluding: !widget.isOpen)` (‏`lib/widgets/layout/adaptive_side_pane.dart:162`). כך הצאצאים שלה לא נסרקים ב-`flushSemantics`.
- **#5779** (8cea1ab86): צילום ההקשר אוסף את `semanticsEnabled` (‏`lib/app_report/services/session_context_snapshot.dart:131-139`) ומעביר ליומן הנייטיב את המסך, סוג הלשונית ומספר הלשוניות. דוח תקיעה חדש יראה אם גשר הנגישות היה פעיל.

### למה אין תיקון נוסף
בדגימה יש רק פריימים של Flutter (`PipelineOwner.flushSemantics` ← `_collectChildMergeUpAndSiblingGroup`), בלי פריים Dart שלנו. לא ידוע מי הפעיל את בניית העץ ואיזה תת-עץ יקר. palmoni5 (28.11) ו-Y-PLONI (11.12) כתבו שה-issue נשאר פתוח עד דוח חדש מגרסה שכוללת את השינויים. הסתרה גורפת של טקסט הספר מהנגישות נדחתה בשרשור, כי היא פוגעת בטכנולוגיה מסייעת.
