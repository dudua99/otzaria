READY
QA בלתי תלוי ל-ta13-8 (לפי notes/testaudit.md סעיף 4). לא נדרשו קומיטים.
ענף: test/audit-semantic-feedback-ta13-8 @ 78052c5fb (3 קומיטים מעל 04dd3bb51: חיזוק, פורמט, חיזוק). רק test/ שונה; אף קובץ לא מופיע ב-testaudit-openprs.txt.
כותרת PR: בדיקות semantic_search ו-search_feedback: חיזוק 3 בדיקות חלשות
אין שורות REMOVE. 3 שורות FIX-WEAK — כל המוטציות שוחזרו:
1. _enforceCaps: `eventCount > maxEvents - 100` — הבדיקה הישנה עוברת, החדשה נכשלת (Actual: 0).
2+3. `return const SizedBox.shrink()` במקום SemanticResultCard — שתי הבדיקות הישנות עוברות, החדשות נכשלות (Actual: 0 / Found 0 widgets).
עמודות הטבלה: תוקנה ב-BODY טעות אחת — _enforceCaps נמצא ב-search_feedback_queue.dart (לא search_feedback_service.dart). שאר ההפניות נכונות (semantic_search_results_screen.dart:970, search_feedback_queue_test.dart:63).
בדיקות test/semantic_search + test/search_feedback (-j 1): ענף 828 עברו/1 נכשלה; בסיס upstream/dev 1b20b6096: 828/1 — זהה (כשל קיים ב-semantic_models_test).
dart analyze נקי; dart format נקי על שני הקבצים.
merge-tree מול upstream/dev נקי; 83 PRs פתוחים — אין קונפליקט חדש.
אין שינוי ויזואלי, אין הגדרה חדשה.
