# navtabs0101 — קריאת הכרטיסיות השמורות פעמיים בעלייה

**אין שינוי.** הקריאה השנייה (NavigationBloc, lib/navigation/bloc/navigation_bloc.dart:28) קיימת כדי לדעת סינכרונית, לפני ש-TabsBloc מעבד את LoadTabs, אם החלון עולה בלי כרטיסיות (NavigationState.startsEmpty, 5acf9a271). זה קובע את חשיפת החלון מאחורי ה-splash.

## הוכחה
- בדיקת ספירה דרך WindowScopeProviders האמיתי: קריאות המשבצת עולות מ-2 (TabsBloc) ל-3 כשנוצר NavigationBloc. הקובץ: wip/fix-navtabs0101 @ 22f556131, test/navigation/start_tabs_read_count_test.dart. על dev 8bd2d6a12: נכשלת (Expected 2, Actual 3).

## היסטוריה
- d682ecc4f (Migrate_to_bloc, 2025): hasTabs קבע את המסך הראשוני.
- 5acf9a271 (28.12.2026): hasTabs משמש עכשיו רק ל-startsEmpty — צביעה מיידית כשאין כרטיסיות, והמתנה לכרטיסייה כשיש.

## למה לא מסירים
- ב-MainWindowScreen.initState, TabsBloc.state.tabs עדיין ריק (LoadTabs אסינכרוני).
- בדיקה זולה של ה-JSON הגולמי אינה שקולה: כרטיסייה שנכשלת בשחזור (ספר חסר) מדולגת, וכשכולן נכשלות החלון היה מחכה ל-failsafe של 8 שניות.
- חיסכון אמיתי מחייב טעינה אחת משותפת לשני ה-blocs (מצב חדש ושינוי סדר) — מחוץ לכלל "רק הסרה".
