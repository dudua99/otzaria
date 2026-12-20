<!-- NOT READY — diagnostics only; no PR. See VERDICT.md for the Windows steps. -->
## אבחון #6956 (C2: קישור בריבוי חלונות נפתח בראשי)
הענף `diag/link-target-6956v4` ‏(35c7f4356) מוסיף שורות `debugPrint('[#6956] ...')`, ‏TODO להסרה:
- `external_activation_service.dart`: לכל קישור שנוקז, ה-action, ‏LastActiveWindow, החלונות הרשומים, היעד שנבחר (lastRegistered/lastVisible), ומי טיפל.
- `app_window_keys.dart` ‏(`activateWindow`): המזהה החדש, הקודם, ו-3 שורות מחסנית.
- `window_listener.dart` ‏(`onWindowFocus` של הראשי).
- `view_window_scope.dart` ‏(`_onWindowChanged`): ‏isActivated וה-current בכל הודעה של חלון Dart.
- `main_window_screen.dart`: איזה חלון שלח את ה-action ומה התוצאה.

## בדיקות
- test/app_scope, ‏test/core/windowing וכל משתמשי ExternalActivationService/LastActiveWindow, ‏`flutter test -j 1`: עם האבחון על upstream/dev 7658a5566 עברו 642, דולגו 2. ב-dev ‏642/2 (ה-[E] היחיד בשניהם הוא small_screens_fixture.dart, שאינו בדיקה).
- `dart analyze` ו-`dart format`: נקי.

<!-- SUITE -->

Refs #6956
