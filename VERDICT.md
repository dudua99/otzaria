NOT READY
NO CHANGE: לקריאה השנייה יש סיבה (5acf9a271, ypl 28.12), ולא ניתן להסיר אותה בלי מצב חדש או שינוי סדר.
- ההוכחה: test/navigation/start_tabs_read_count_test.dart (ב-wip/fix-navtabs0101 @ 22f556131) בונה את WindowScopeProviders האמיתי וסופר קריאות משבצת: TabsBloc=2, ואחרי NavigationBloc=3 — נכשל על dev 8bd2d6a12. כלומר NavigationBloc קורא שוב את כל הסשן (TabsRepository.loadTabs: פענוח JSON ובניית כל OpenedTab, כולל קריאות ViewModePreferences לכל ספר), רק בשביל isNotEmpty.
- המקור: d682ecc4f (מרץ 2025, Migrate_to_bloc) — אז hasTabs קבע את המסך הראשוני. היום השימוש היחיד הוא NavigationState.startsEmpty, שהוסיף 5acf9a271 (28.12): MainWindowScreen.initState (main_window_screen.dart:693) מחליט לפיו אם לצבוע מיד מאחורי ה-splash, ו-_scheduleSplashReveal (שורה 845) אם לחכות לכרטיסייה.
- למה אי אפשר רק להסיר: ההחלטה נקראת סינכרונית ב-initState, באותו build שבו נוצר TabsBloc; LoadTabs הוא אירוע אסינכרוני, ולכן TabsBloc.state.tabs עדיין ריק באותו רגע.
- תחליף זול ("יש JSON בסשן") אינו שקול: loadTabs מדלג על כרטיסייה שנכשלת בשחזור (ספר חסר, tabs_repository.dart:100). כשכל הכרטיסיות נכשלות, startsEmpty היה false ואין כרטיסייה — החלון נשאר מאחורי ה-splash עד ה-failsafe של 8 שניות (main_window_screen.dart:822).
- מה שהיה נדרש כדי לחסוך: טעינה סינכרונית אחת שמשותפת לשני ה-blocs (TabsBloc מקבל את התוצאה בבנאי, או startsEmpty מחושב מאותה קריאה ב-window_scope_providers). זה מצב/העברה חדשה ושינוי סדר של LoadTabs/AddTab/_replaceWindowTabs — לא "רק הסרה" לפי הכלל של 11:10Z. להחלטת הרכז/המתחזקים אם זה שווה.
- העלות בפועל: קריאה אחת נוספת של השורה מהמסד הפתוח ובניית עצמים לכל כרטיסייה שמורה, בעלייה בלבד (לא נמדד בזמן; תלוי במספר הכרטיסיות).
אין ענף תיקון, אין שינוי קוד.
