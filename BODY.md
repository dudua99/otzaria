## מה המשתמש עושה
פותח את התוכנה (או חלון נוסף) עם כרטיסיות שמורות מהפעם הקודמת.

## מה היה
בעליית כל חלון הסשן השמור שוחזר פעמיים:
1. `NavigationBloc` קרא בבנאי ל-`TabsRepository.loadTabs()`: שאילתה על `window_sessions`, פענוח ה-JSON של כל הסשן ובניית כל הכרטיסיות (`OpenedTab.fromJson`, ולכל כרטיסיית ספר גם `LineScrollController`, `ValueNotifier` וקריאת העדפות התצוגה), רק כדי לדעת אם יש כרטיסיות. אחר כך הן נזרקו. זה רץ בתוך `build`, לפני שהמסך הראשי קיים.
2. `TabsBloc` (אירוע `LoadTabs`) שחזר את אותו סשן שוב.

## מה השתנה
`TabsBloc.loadSavedTabs()` משחזר את הסשן פעם אחת ושולח את התוצאה ב-`LoadTabs`. `NavigationBloc` מקבל `hasSavedTabs` מה-`TabsBloc` ולא משחזר בעצמו.
`LoadTabs()` בלי ארגומנט ממשיך לשחזר מהסשן כמו קודם.

## למה שום דבר אחר לא משתנה
- המסך הראשון נקבע מאותה תשובה: יש כרטיסיות ששוחזרו ← עיון, אין ← ספרייה (נבדק בשני המצבים).
- חלון שנפתח עם קבוצת כרטיסיות מועברת אינו משחזר סשן. גם קודם נשלח בו `NavigateToScreen(reading)` (`openedWithTab`), ולכן התוצאה זהה.
- השחזור עדיין סינכרוני ב-`build`, פעם אחת במקום פעמיים.

## מספרים
| | לפני | אחרי |
|---|---|---|
| קריאות הסשן השמור בעליית חלון | 2 | 1 |
| כרטיסיות שנבנות מה-JSON (15 שמורות) | 30 | 15 |

זמן: שחזור אחד של 15 כרטיסיות ספר (7.4KB JSON) לוקח כ-0.6ms (חציון, `flutter test` במצב JIT, 5 הרצות). זה מה שנחסך בכל עליית חלון. הרווח בזמן קטן. בנוסף הקוד פשוט יותר: `NavigationBloc` כבר לא תלוי ב-`TabsRepository`.

שורות ב-`lib/`: ‎+33 ‎-16 (נטו ‎+17).

Refs #1692

## בדיקות
- בדיקה חדשה `test/app_scope/window_start_session_reads_test.dart`: עם 15 כרטיסיות שמורות, עליית `WindowScopeProviders` קוראת את הסשן פעם אחת (על dev: פעמיים), משחזרת 15 כרטיסיות, הכרטיסיה הפעילה 7, מסך עיון. בלי כרטיסיות: מסך ספרייה.
- עודכנו הקריאות ל-`NavigationBloc` בבדיקות (`hasSavedTabs` במקום `tabsRepository`).
- `test/app_scope test/navigation test/tabs test/history test/workspaces test/utils` ועוד 4 קובצי בדיקה שנגעתי בהם: 4985 עברו, 46 דולגו. כישלון אחד לא קשור (`navigation_repository_test`: ‏`chmod 000` לא חוסם משתמש root בסביבת הבדיקה).
- `flutter analyze`: ללא בעיות.

<!-- SUITE -->
