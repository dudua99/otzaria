<!-- להוספה לגוף PR #8594, אחרי הסעיפים הקיימים -->
## ידית גרירה (שש נקודות)

לבקשת Nathaniel-260: בכל שורה ברשימת שולחנות העבודה יש עכשיו ידית של שש נקודות בצד ההתחלה של השורה (מימין, לפני האייקון), באותו אייקון, גודל (24) וצבע (onSurfaceVariant) של ידית הסידור ברשימת התוספים בהגדרות, ועם אותו הסבר בריחוף: "גרור ושחרר לשינוי סדר". מעל הידית הסמן הוא יד אוחזת (grab).

- הידית מופיעה רק כשאפשר לסדר: ברשימה עם onReorder, בלי טקסט חיפוש, ורק כשיש יותר משולחן עבודה אחד. ברשימות ההיסטוריה והסימניות אין onReorder, ולכן הן לא השתנו בכלל.
- כל השורה נשארת ניתנת לגרירה כמו קודם. במגע: גרירה שמתחילה על הידית מתחילה מיד, בלי לחיצה ארוכה; בשאר השורה עדיין צריך לחיצה ארוכה, כך שהחלקה על השורה ממשיכה לגלול את הרשימה.
- הידית נמצאת בצד ההתחלה והפעולות בצד הסוף, כך שהיא לא מכסה אותן. היא תופסת 28 פיקסלים (24 לאייקון ו-4 רווח), ושם ארוך נחתך בדיוק ב-28 פיקסלים יותר (320 → 292 ברשימה ברוחב 384).
- השינוי כולו ב-`ItemsListView`: הידית נכנסת לפני האייקון של השורה, בלי לגעת ב-`CompactListRow`.

### בדיקות נוספות
- `test/workspaces/workspaces_view_test.dart`, קבוצה "ידית גרירה (שש נקודות)": ידית בכל שורה בצד ההתחלה בלי לכסות את השם, עם סמן grab; אין ידית בזמן חיפוש והיא חוזרת כשהחיפוש מתנקה; אין ידית כשיש שולחן אחד; גרירה בעכבר מהידית; גרירה במגע מהידית בלי המתנה; החלקה במגע על השורה מחוץ לידית גוללת ולא גוררת.
- `test/widgets/lists/items_list_view_test.dart`: בלי onReorder (היסטוריה, סימניות) אין ידית.
- 4 מהבדיקות החדשות נכשלות על a1a6b8b9e ועוברות אחרי השינוי. כל הבדיקות הקשורות (12 קבצים שמייבאים את הרשימה, השורה או מסך שולחנות העבודה, יחד עם test/workspaces, test/bookmarks ו-test/history): 863 עוברות ואחת מדולגת, לעומת 856 עוברות ואחת מדולגת על a1a6b8b9e (ההפרש הוא 7 הבדיקות החדשות). `flutter analyze` נקי, `dart format` נקי, ui_lint בלי הפרות חדשות.

### צילומים מהאפליקציה (ידית הגרירה)
אלה צילומים של האפליקציה האמיתית בבנייה ל-Linux על Xvfb, עם ספרייה v44 וממשק בעברית, ברוחב חלון 1280. בכל השוואה **משמאל: אחרי, מימין: לפני (a1a6b8b9e)**.
- הרשימה במנוחה: ![רשימה](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/compare_list.png)
- עכבר מעל הידית של "שיעור גמרא" (אחרי מופיע ההסבר "גרור ושחרר לשינוי סדר"; לפני העכבר באותה נקודה): ![ריחוף](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/compare_hover.png)
- בזמן גרירה של "הכנה לשבת" מהידית אל "לימוד יומי": ![גרירה](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/compare_dragging.png)
- חלון צר (560): לחלונית יש רוחב קבוע של 384, והשם הארוך נחתך רק ב-28 פיקסלים יותר: ![צר](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/compare_narrow.png)
- הצילומים המלאים: [after_list](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/after_list.png) · [before_list](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/before_list.png) · [after_hover](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/after_hover.png) · [after_dragging](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/after_dragging.png) · [after_narrow](https://raw.githubusercontent.com/dudua99/otzaria/0708473e6542b2a14196a8e0f5f38528cd989cad/after_narrow.png)

סמן העכבר עצמו (היד האוחזת) לא נראה בצילום, כי Xvfb לא מצייר אותו. הוא נבדק בבדיקה.
