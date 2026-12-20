READY
QA בלתי תלוי (worker U10) של fix/drag-preview-follows-cursor-7771v2 בראש fde6186ab. לא נדחפו קומיטים. הענף כבר על upstream/dev 7658a5566.
כותרת PR: תיקון issue #7771 — הטקסט הנגרר נראה כמו בוורד ובדפדפן. PR חדש, ‏Fixes #7771. ה-issue פתוח, ואין PR פתוח אחר עליו (#7820 סגור).
סיבת הסגירה של #7820 טופלה בשורש. ‏_startSystemDrag מעביר עכשיו את הכיוון של הטקסט הנבחר (selectedTextDragDirection, התו החזק הראשון, וכיוון הדף כשאין אות). הפרמטר textDirection הוא חובה, בלי ברירת מחדל RTL.
ה-ui.Picture משוחרר ב-finally אחרי toImage. בבדיקה: onCreate 1, onDispose 1.
אימות שהבדיקות נכשלות בלי התיקון: על 5b2eec0c16 (ראש #7820), עם hotspot_test בלי בדיקת selectedTextDragDirection שלא קיימת שם, 9 נכשלו ו-8 עברו. 8 ה-LTR נכשלו עם hotspot x=150 מתוך 156, ב-DPR ‏1, ‏1.25, ‏1.5 ו-2, ועוד ה-Picture. זה תואם לממצא של Y-PLONI.
ב-dev שני קובצי הבדיקה לא מתקמפלים (אין buildSelectedTextDragPreview).
סוויטה (54 קבצים: test/text_book/view/selection, מי שמייבא את selected_text_drag.dart, test/theme), ‎-j 1‎, Flutter 3.50.1: בענף 611 עברו, 0 נכשלו, 0 דולגו. ב-dev עם 2 הקבצים החדשים: 589 עברו, ו-2 קבצים לא נטענו. זה תואם לדיווח של היוצר.
dart analyze ו-dart format נקיים על 4 הקבצים. ui_lint: 0 חדשות, ו-baseline.json לא השתנה.
merge-tree מול dev נקי. מול 30 ה-PR הפתוחים אין קונפליקט חדש: 9 שמתנגשים עם dev מתנגשים גם עם הענף, ואף אחד מהם לא בקבצים של הענף.
קראתי את ה-diff שורה אחרי שורה. ‏Theme, ‏MediaQuery ו-Directionality נקראים לפני ה-await. התמונה משוחררת גם כשהגרירה כבר לא פעילה. הכיוון מחושב מהטקסט המקורי, והתצוגה מהטקסט אחרי trim. רווח מוביל הוא ניטרלי, ולכן זה לא משנה.
אין הגדרה חדשה. ‏super_native_extensions לא שונה.
להחלטת המתחזקים (כמו בגוף): הכיוון לפי התו החזק הראשון של הבחירה, ולא לפי כיוון הפסקה.
מומלץ לבדוק מקומית ב-Windows: WINDOWS-LOCAL-CHECK של היוצר, גרירה של "drag text" ושל שורה בעברית אל Word ב-100%, ‏125%, ‏150% ו-200%. התמונה נראית רק בגרירה נייטיבית, ולכן אין צילומים מלינוקס (REAL SHOTS NEEDED ב-BODY).
