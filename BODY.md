# raillabel0101: לחיצה על המילה שמתחת לסמל בסרגל הניווט לא עושה כלום

## מה יש היום (dev ‏0f5df3b1c4)
`lib/widgets/navigation/nav_rail_item.dart`: רק ל-`IconButton` של הסמל יש `onPressed: onTap`. התווית שמתחתיו היא `Text` בתוך `AnimatedDefaultTextStyle`, בלי שום מטפל לחיצה. גם הרווח של 2 פיקסלים ביניהם (`_labelGap`) וה-padding של הפריט אינם לחיצים. זה חל על כל פריטי הסרגל הראשי, כי כולם נבנים ב-`_buildNavRailItem` וב-`_buildPinnedItemNavRailItem` (`lib/navigation/view/main_window_screen.dart`): ספרייה, איתור, עיון, חיפוש, כלים, תוספים מוצמדים והגדרות.

## האם המילה הייתה לחיצה פעם? כן. זו נסיגה
- **עד 779e0b85f** ‏(userbot000, ‏9.11.2025, "תיקונים כללים קטנים". הגרסה הראשונה שמכילה אותו היא 0.9.71) הסרגל הרחב היה `NavigationRail` של Flutter עם `labelType: NavigationRailLabelType.all`. שם כל יעד עטוף ב-ink response אחד שמכסה גם את הסמל וגם את התווית, ולכן לחיצה על המילה עברה ל-`onDestinationSelected`.
- **779e0b85f** החליף את `NavigationRail` ב-`_buildNavButton`: ‏`IconButton` ומתחתיו `Text` פשוט. לפי הקוד, המטרה הייתה גלילה כשהחלון נמוך, וחלוקה לכפתורים עליונים ותחתונים עם `Spacer`. ההודעה לא מזכירה את התווית, ולא נראה שהשינוי בה היה מכוון.
- **58ebe599b** ‏(palmoni5, ‏10.4.2026, "עיצוב ספריה וניווט") העביר את אותו מבנה לרכיב `NavRailItem`. גם שם התווית היא `Text` בלי לחיצה.
- בשום גרסה של `nav_rail_item.dart` (כל 20 הקומיטים, כולל המעבר בקומיט 81177ca4f) לא היה `InkWell`, `GestureDetector` או `onTap` על התווית.

## איך לתקן (בלי קוד בשורה הזו)
התיקון הקטן ביותר שמחזיר את ההתנהגות של `NavigationRail`: לעטוף את ה-`Column` של הפריט באזור לחיצה אחד שקורא ל-`onTap`, בלי הגדרה חדשה. הסמל, התווית והרווח ביניהם יהיו לחיצים. ה-`IconButton` יישאר, בשביל הפוקוס מהמקלדת וה-tooltip. צריך לשים לב:
- לא ליצור שתי קריאות ל-`onTap` בלחיצה על הסמל.
- לא לשבור את ה-`MergeSemantics` (התווית היא השם הנגיש).
- לא לשבור את `tourTargetKey` ו-`tourItemKey` של הסיור.
- בדיקה: `tester.tap(find.text('חיפוש'))` נכשלת על dev ועוברת אחרי התיקון.

לא מצאתי issue פתוח על זה. חיפשתי בחיפוש של GitHub כמה ניסוחים.
