READY
בדיקה ולא תיקון (טבלה בלבד, לא נדחף קוד). dev `0f5df3b1c` (אחרי 8bd2d6a126 נוסף רק #8621). Flutter 3.50.4.
29 ה-PRs: 27 מתמזגים נקי עם dev; לכל אחד מהם `flutter analyze` על המיזוג נקי, וקובצי הבדיקה של ה-PR עצמו עוברים על המיזוג.
חריגים בבדיקות (לא של ה-PR): #8735 (2), #8722 (1), #8721 (1) — בדיקות chmod שנכשלות גם על dev נקי בקונטיינר הזה (root מתעלם מ-chmod).
שני PRs בקונפליקט:
- #8428: רק docs/design-system/CI_ENFORCEMENT.md. הפתרון הנכון: המסמך של dev (שורת Flutter 3.50.4, allows 47) + baseline 483, ‏UIL-020 ‏100, ‏UIL-029 ‏64 (= baseline.json הממוזג). כך analyze נקי, 199 בדיקות עוברות כולל ci_enforcement_catalog, ‏ui_lint --check 0. לא להעתיק את הגרסה של הענף — היא מחזירה 3.50.1, ‏allows 49 ו-UIL-020 ‏103.
- #8397: קונפליקט בקובץ הבדיקה small_screens_bottom_bar_test.dart (שני הצדדים מוסיפים בדיקות באותו מקום; להשאיר את שתיהן). אחרי המיזוג analyze נקי, אבל 2 מתוך 4 בדיקות #8387 נכשלות: #8621 (cd63f16f9) החליף את NavigationBar ב-MainNavigationBar (‏find.byType(NavigationBar) לא מוצא כלום), ובקריאה אף יעד לא נבחר, ולכן "ספרייה" כבר אינה התווית הנבחרת שהבדיקה מצפה שתיחתך. על ראש ה-PR לבדו 4/4 עוברות. קוד ה-lib (‏BottomNavLabels.oneLine) עדיין רץ, כי MainNavigationBar יורש מ-NavigationBar. צריך סבב: מיזוג dev ובדיקות שבוחרות יעד קודם.
#8606 / #8611 לא מחקו ולא שינו שם של שום קובץ. אף PR לא נוגע בקוד ש-#8606 החליף (page_shape_screen, splited_view_screen, talmud_daf_strategy) חוץ מ-#8733, שכבר מבוסס אחרי #8606. ‏#8397 נוגע ב-main_window_screen.dart ש-#8611 שינה, אבל במקום אחר (כ-25 שורות משם).
חפיפה בקובץ עם #8678 (12 PRs, ראו בטבלה): בכולם המיזוג נקי, analyze נקי והבדיקות עוברות; לפי blame בטווח ±12 שורות מכל hunk, אין hunk שיושב ליד קוד של #8678.
הטבלה: TABLE.tsv. לא נפתח PR ולא נכתבו תגובות.
