NOT READY
ענף: test/audit-ta3e @ e7d826fd6 — ריק נטו מול upstream/dev 6e2933a3e (git diff --stat ריק).
28.12 (T1, אחרי QA של T2 ב-prbody/ta3e-g-qa): ההסרה היחידה (items_list_view_test:245 «groupKeyBuilder מקבץ פריטים מעורבבים לפי מפתח») הוחזרה ב-e7d826fd6 — היא הבדיקה היחידה של groupKeyBuilder בלי groupTitleBuilder (מוטציה groupTitleBuilder?.call ← groupTitleBuilder!.call ב-items_list_view.dart:304 נתפסת רק בה). מקובל עליי.
אין מה להגיש מהקבוצה: לא לכלול את test/audit-ta3e ב-PR המאוחד. כל קובצי test/widgets/lists ב-ledger.
