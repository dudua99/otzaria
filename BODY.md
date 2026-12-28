## מה היה שבור
בחלון צר (סרגל הניווט התחתון) עם כלים מוצמדים, או בגודל טקסט גדול, התווית של היעד הנבחר לא נכנסת ברוחב של יעד אחד. היא נשברה לשתיים או שלוש שורות, גם באמצע מילה ("ספרי/ה", "Libr/ary"), והאייקון של היעד הנבחר עלה מעל שאר האייקונים, בגובה אחר לכל תווית: בחלון של 432 פיקסלים עם 5 כלים מוצמדים, האייקון של "ספרייה" ב־738 ושל "מילון ארמי-עברי" (3 שורות) ב־730, במקום אותו גובה.

זה קורה למי שבחר "צפיפות ממשק: רגיל" בחלון צר (בלי בחירה, חלון צר הוא "מצומצם" ובלי תוויות).

## הסיבה
NavigationBar של Flutter מצייר את התווית ב־`Text` בלי `maxLines`, וממרכז אייקון + תווית יחד, כך שתווית של כמה שורות מזיזה את האייקון שלה למעלה. מאז 5e73c1b15 (מערכת עיצוב, review-r3 q-bottom-bar) הסרגל עובר ל־`onlyShowSelected` כשהתווית הארוכה לא נכנסת, אבל התווית של היעד הנבחר עדיין מוצגת באותו רוחב צר, וכשגם היא לא נכנסת היא נשברת.

## התיקון
`BottomNavLabels.oneLine`: כל יעד בסרגל עטוף ב־`DefaultTextStyle` של שורה אחת עם שלוש נקודות (`maxLines: 1`, `softWrap: false`, `TextOverflow.ellipsis`). כל התוויות בגובה של שורה אחת, האייקון הנבחר תמיד באותו גובה, ותווית ארוכה נקטעת בשלוש נקודות ולא באמצע מילה. העטיפה היא על כל יעד ולא על הסרגל, כי ה־Material של הסרגל מאפס את `DefaultTextStyle`. ההחלטה מתי להציג תוויות (`behaviorFor`) לא השתנתה.

Fixes #8387

## צילומים מהאפליקציה
האפליקציה האמיתית, בניית Linux על Xvfb עם ספריית v41, חלון 432×800, ממשק עברי, צפיפות "רגיל", 5 כלים מוצמדים (לוח שנה, מדות ושיעורים, הערות אישיות, מילון ארמי-עברי, ביוגרפיות). למעלה לפני (dev 68c5cad04), למטה אחרי.

"ספרייה" נבחרת:

![ספרייה לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8387-real/crop_library_before_after.png)

"מילון ארמי-עברי" נבחר:

![מילון לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8387-real/crop_dictionary_before_after.png)

חלון מלא: [לפני, ספרייה](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8387-real/before_library.png) · [אחרי, ספרייה](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8387-real/after_library.png) · [לפני, מילון](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8387-real/before_dictionary.png) · [אחרי, מילון](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/8387-real/after_dictionary.png)

מהעץ של האפליקציה בזמן הצילום: לפני — "ספרייה" בגובה 32 (שתי שורות), "מילון ארמי-עברי" בגובה 48 (שלוש שורות), האייקון הנבחר ב־738 / 730. אחרי — שתיהן בגובה 16 (שורה אחת, עם שלוש נקודות), האייקון הנבחר ב־746 בשני המקרים.

## בדיקות
- חדש ב־`test/navigation/small_screens/small_screens_bottom_bar_test.dart` (החלון הראשי האמיתי, גופנים אמיתיים): 432 בעברית עם 5 כלים מוצמדים, ו־432 באנגלית בטקסט 1.3 עם כלי מוצמד — כל התוויות בגובה שורה אחת והתווית הנבחרת נקטעת בשלוש נקודות. על dev שתיהן נכשלות (גבהים 16/32/48 ו־21/42/60). ל־fixture נוסף פרמטר `pinnedTools`.
- `flutter test -j 1 test/navigation`: בענף 791 עברו, 1 נכשלה; ב־dev 789 עברו, 1 נכשלה. הכישלון זהה בשניהם ואינו קשור (`navigation_repository_test.dart`, "מסד שאינו קריא" — הסביבה רצה כ־root).
- שאר הבדיקות שמייבאות את הקבצים שנגעו (7 קבצים: simple_text_viewer, windows_jump_list_service, attached_libraries_deep_link, settings_variable_labels, plugin_install_decision, plugin_tab_page_entrypoint, offscreen_selection_toolbar): בענף 235 עברו, ב־dev 235 עברו.
- `dart analyze` ו־`dart format` נקיים על הקבצים שנגעו; `ui_lint` בלי הפרות חדשות, ה־baseline לא השתנה.

## להחלטת המתחזקים
תווית נבחרת ארוכה מדי לרוחב של יעד נקטעת עכשיו בשלוש נקודות (כמו התוויות של הסרגל הצדדי, `nav_rail_item.dart`). ל־יעדים בסרגל התחתון אין tooltip עם השם (`tooltip: ''`), כך שהשם המלא נשמע בקורא המסך אבל לא נראה. חלופה: לתת לתווית הנבחרת לחרוג מעל המקום הריק של השכנים (בלי תוויות ב־onlyShowSelected), וזה דורש יעד מותאם במקום NavigationDestination.

<!-- SUITE -->
