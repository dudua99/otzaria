READY
PR רק אחרי ש-#8306 (ypl) ו-#8320 (שלנו) ימוזגו. מול כל אחד מהם יש קונפליקט חדש, כי שניהם משנים בדיוק את שורות הפוקוס האלה. לכל אחד מוכן ענף וריאנט. אחרי מיזוג: rebase על dev, או לקחת את הווריאנט המתאים.
ענף: perf/reader-dialog-rebuild-load-settings @ 1bbab3a8f, על upstream/dev 2eb9b4caa, ‏4 commits:
  9d360a245 בדיקה → 7aa71ff83 תיקון 1 (דיאלוג) → c57e677e5 בדיקה → 1bbab3a8f תיקון 2 (שולחנות). שני התיקונים בלתי תלויים, ואפשר להוריד אחד מהם.
וריאנטים: perf/reader-dialog-rebuild-on-8306 @ df67e23a5 (על ראש #8306 ‏8a5066422; `isContentCovered` מקבל `route:`), ו-perf/reader-dialog-rebuild-on-8320 @ 9b017053d (על ראש #8320 ‏636ab8ad8). 44 בדיקות מפתח עוברות בשניהם. הבדיקות החדשות נכשלות על שני ראשי ה-PR, כלומר הבעיה נשארת גם אחריהם.
כותרת PR: ביצועים: פתיחת דיאלוג ועדכון של שולחנות העבודה אינם בונים מחדש את כל הקוראים הפתוחים
מה נמצא ותוקן (15 כרטיסיות, v44, profile):
- דיאלוג היסטוריה: 20,546 → 4,059 ווידג'טים. סימניות: 17,913 → 1,426. שולחנות: 36,711 → 3,680. גם הסגירה חוסכת בנייה מלאה.
- הבנייה הארוכה, normal: ‏30.6/28.4/42.7 → ‏6.2/4.1/6.4 ms. ‏weak: חסימת UI ‏123/107/160 → ‏54/48/93 ms, תגובה ‏201/172/205 → ‏129/127/120 ms.
- הסיבות: ModalRoute.of(context) ב-text_book_screen.dart (שורות 665 ו-1125 בבסיס), ו-WorkspaceScope.of(listen: true) ב-didChangeDependencies (שורה 530).
lib: ‎+31 ‎-4 (נטו ‎+27). אין הגדרה חדשה, אין שינוי UI, אין שינוי ב-pubspec.
בדיקות: 119 קבצים, -j 1. בענף 3,257/0/4 (עברו/נכשלו/דולגו). בבסיס 3,255/2/4, ושני הכישלונות הם שתי הבדיקות החדשות. analyze, format ו-ui_lint נקיים.
merge-tree: נקי מול #7528 #8156 #8157 #8307 #8309 #8318 #8335 #8337. ‏#7710 ו-#7732 מתנגשים כבר מול dev. ‏#8306 ו-#8320 מתנגשים, וזה הסיבה לווריאנטים.
לבדיקת QA:
(1) הפוקוס אחרי סגירת דיאלוג: מקלדת בספר, Ctrl+F, חיצים. במובייל: שהמקלדת לא קופצת (54dfa1113).
(2) מעבר שולחן מסתיר או מציג את לשונית הסימניות של הספר.
(3) Builder מחזיק closure שלוכד את `reader` מהבנייה האחרונה של ה-State. הוא נבנה מחדש רק כשה-route משתנה, ואז מחזיר את אותו מופע. לבדוק שאין state ישן (round24, ‏#8207).
(4) WorkspaceBloc שמוחלף ב-provider אחר: המנוי לא יעבור אליו. היום יש אחד לחלון.
סקירת היחידה (LOADS.tsv): כל הכתיבות לדיסק קטנות. החלפת כרטיסייה כותבת 46-56 KB (היסטוריה וכרטיסיות), מתג בהגדרות 4-8 KB, והדיאלוגים 0-14 KB. מההגדרות לא נשאר דבר שרץ אחרי הסגירה. שמירת היסטוריה עם 200 רשומות: 4.2 ms ב-UI (JIT). שמירת שולחנות 5x15: ‏2.6 ms. מסך ההגדרות שנשאר חי מוסיף 1,316 ווידג'טים (3.9%) לשינוי גופן. כל אלה מתחת לסף. הבא בתור: ModalRoute.of ב-commentators_tab_screen.dart:1040 וב-simple_text_viewer.dart:1187.
שחזור: tool/perf_probe מ-origin/perf/action-probe-btn, ו-loadsettings_test.dart (בענף הזה) לתוך integration_test/action_probe/:
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/loadsettings_test.dart --cpu normal --data real --runs 3 --warm 2 --count-builds --only 'history dialog open,bookmarks dialog open,workspace dialog open +2s' --out after.tsv  (ו---cpu weak --runs 2 בלי --count-builds; אותו דבר על dev עבור "לפני"). ‏python3 med.py <tsv> מחשב את החציונים.
