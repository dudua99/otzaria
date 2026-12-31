READY
שלושה ענפים, כל אחד PR נפרד, כולם על upstream/dev aa70ad07f (נבנו מחדש ב-cherry-pick מ-wip/fix-winsem30{,-b,-c}, בלי force push):
a) READY fix/switch-row-state-screen-reader @ af0a2448d — "תיקון: שורות מתג, רדיו ותיבת סימון מגיעות לקורא המסך ב-Windows עם המצב". בדיקות קשורות: ענף 684/0, dev 677/7 (7 = החדשות). שורש: 2c9936b9c.
b) READY fix/commentaries-handle-semantics @ 97e5a0517 — "תיקון: ידית "הצג מפרשים" היא צומת נגישות משלה ולא כל אזור הקריאה". ענף 173/0, dev 172/1. שורש: 5e73c1b15.
c) READY fix/nav-toggle-name @ 8b2f6d7ec — "תיקון: לכפתור "הצג ניווט" יש שם, ופסי שינוי הגודל לא מופיעים לקורא המסך". ענף 694/0, dev 692/2. שורש: baba2cbe6 + 19d6b22fe. פינות החלון הראשי: NEEDS LIBRARY MERGE dudua99/window_manager fix/resize-edges-no-semantics @ cbd96b8 (PR נפרד לספרייה, לא חוסם את c).
Refs: אין issue ציבורי — בקשת הבעלים (winreader30). BODY.md מחולק לשלושה PR.
analyze/format נקיים, ui_lint 0 חדשות בכל השלושה.
התנגשויות: רק מול #8583 שלנו (a: find_ref_panel.dart, c: nav_side_panel.dart), שורה אחת כל אחת.
Windows: הרצות 52862414971 ו-52870177620 (ענפי tmp/winsem30-out-*): עץ Dart מאשר a, b, c; MSAA ריק בשתיהן — מומלצת בדיקת Narrator מקומית.
בלי PR ובלי תגובות. ענפי tmp/winsem30-* אפשר למחוק.
