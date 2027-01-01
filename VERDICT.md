READY
ענף: refactor/split37 @ dfedccc3c8 (ללא commits של QA, לא היה מה לתקן). אין PR.
QA עצמאי (worker 00-D) של prbody/split37-fix. חזרתי על הוכחות 1-4 בעצמי:
הוכחה 1: split_check.py upstream/dev HEAD: ‏MISSING code 0, ‏MISSING imports 0, ‏ADDED code 6 (רק שמות ה-export show), ‏NAMES 28->28. בדיקה משלי: הבלוקים שעברו זהים לשורות של dev, שורה מול שורה (278-776 -> anchored_app_menu.dart, ‏1289-1317 + 1348-1545 -> app_menu_items.dart). ההבדל היחיד הוא שורה ריקה בקצה. ייבוא app_menu_presentation עבר לקובץ החדש.
הוכחה 2: מספר ההפניות ב-lib/test/integration_test/tool/packages/docs (בלי import/export) זהה ב-dev ובענף: buildAppMenuRowContent 15, ‏buildAppPopupMenuItem 24, ‏buildAppCustomPopupMenuItem 2, ‏AppMenuRowEntry 8, ‏buildAppSubmenuItemStyle 10, ‏buildAppSubmenuPopupMenuItem 6, ‏showAnchoredAppMenu 24, ‏dismissAnchoredAppMenus 3, וגם הפרטיים: _SubmenuItemWidget 5, ‏_AnchoredMenuRoute 4, ‏_pushAnchoredMenu 3. אף בדיקה לא קוראת את הקבצים כטקסט. ‏raw_menu_rule (UIL-014) בודק סוגים ולא נתיב, והקבצים החדשים לא מפעילים אותו.
הוכחה 3: ‏flutter analyze (כל הפרויקט) נקי. ‏dart format על 3 הקבצים: 0 שינויים. ‏dart tool/ui_lint_cli.dart --check: אין הפרות חדשות. ‏tool/ לא השתנה.
הוכחה 4: כל הבדיקות מקומית (Flutter 3.50.1, Linux, root, ‏-j 2), הענף מול dev ‏ca66bd5a2 (הבסיס של הענף):
- הענף, ריצה מלאה: ‏+42350 ‏~452 ‏-27.
- dev: בריצה המקבילה הזיכרון נגמר אחרי ‏+38904 ‏~452 ‏-27. 27 הכשלים זהים בשמם לכשלים של הענף (diff ריק). כולם בגלל root/סביבה (app_paths, ‏installer/release packaging, ‏library_update READONLY, תיקייה חסומה וכו'), ואין ביניהם בדיקת תפריט.
- 634 הקבצים ש-dev לא הגיע אליהם הורצו שוב על אותה רשימה בדיוק: dev ‏+8024 ‏~9 ‏-0, והענף ‏+8024 ‏~9 ‏-0.
- מגבלה: הספירה הכוללת של dev לא נמדדה בריצה אחת, בגלל חפיפה בין שתי הריצות. הכשלים זהים, ובחלק החופף הספירה זהה בדיוק.
התנגשויות: merge-tree מול dev העדכני 1c6c0fe91: נקי. ‏88 ראשי PR ב-upstream מ-#8300 ומעלה שלא נכנסו ל-dev: אין התנגשות חדשה. ההתנגשות היחידה היא עם #8306, שכבר מוזג ב-squash, ולכן לא רלוונטית.
סעיף 8 של QA.md (snapshot/רצפים/חלון שני/אזהרה/עלות/מצב סגור): לא רלוונטי. זו העברת קוד בלבד, והקוד זהה בייט בייט, כך שאין שינוי התנהגות.
PR title: פיצול: בוני שורות התפריט ותת-התפריט עברו מ-app_popup_menu.dart ל-app_menu_items.dart (PR מאוחד עם split34/35/36, func35-37 לפי החלטת הרכז). אין Fixes/Refs: זה refactor ולא issue.
בדיקה חזותית מקומית: לא נדרשת, כי הקוד זהה.
