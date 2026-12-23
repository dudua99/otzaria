NOT PROVEN
ROOT CAUSE MISSED BY THE BRANCH: FocusRepository.requestBookContentFocus (focus_repository.dart:283) calls requestFocus() on the book's FocusNode while it is not attached yet (the book is still loading). Flutter keeps that request and runs it when the Focus widget mounts (FocusNode._reparent), even under an open dialog. Candidate fix (3 lines, CANDIDATE.patch) on top of the branch: 20/20 kept.

QA 8051r (worker 99-U9). האפליקציה האמיתית ב-Linux (Xvfb + openbox, he_IL), מקשים אמיתיים של X דרך xdotool (לא sendKeyEvent). אין PR ואין תגובות.
- dev = upstream/dev 4ba95a19d. ענף = dev + cherry-pick של 4c1324805, 16f1d9b97 (= 20ef2f175 מקומי; זה התוכן של fix/search-dialog-focus-8051 @ 16f1d9b97). מועמד = ענף + CANDIDATE.patch.
- Flutter 3.50.1, Ubuntu 24.04 native, WPE 2.48.7 (+ספריות lunar ו-libjpeg62 לפי SHOTS.md), ספרייה v41-20261126162443 (מסד + אינדקס, sha256 תואמים), `flutter test integration_test/focus_8051_test.dart -d linux` (debug).
- ההשהיה (לא נכנסה לקומיט, DELAY-local.patch): בתחילת TextBookBloc._onLoadContent (lib/text_book/bloc/text_book_bloc.dart), `Future.delayed(QA_LOAD_DELAY_MS)`; 3000ms, ובמסלול ג' 30000ms (העלייה של האפליקציה עצמה לוקחת ~17 שניות עד שהחלון מקבל מקשים, ו-3 שניות כבר עברו).
- בכל ניסיון: פתיחת ספר באותה קריאה שהספרייה עושה (bookOpenCoordinatorOf(fromLibrary: true).openBook), מיד Ctrl+O / Ctrl+Shift+F, מחכים שהשדה יופיע, מקלידים "123", מחכים לסוף הטעינה + 1.5 שנ', מקלידים "456". KEPT = בשדה "123456". נרשמו primaryFocus ושרשרת ה-widgets שלו (logs/).

## תוצאות (KEPT / ניסיונות תקפים)
| מסלול | dev | ענף | מועמד |
|---|---|---|---|
| א. ספר מהספרייה + Ctrl+O (השהיה 3 שנ', בראשית) | 0/3 | 0/3 | 2/2 |
| ב. אותו דבר + Ctrl+Shift+F | 0/3 | 0/3 | 2/2 |
| ג. עלייה עם טאב אחרון שמור + Ctrl+O (השהיה 30 שנ') | 0/3 | 3/3 | 2/2 |
| ד. Ctrl+Tab לטאב שמור שלא נטען + Ctrl+O (3 שנ') | 0/2 | 2/2 | 2/2 |
| בלי השהיה, שו"ע או"ח, א' ×5 + ב' ×5 | 0/10 | 0/10 | 10/10 |

- בכל LOST: הפוקוס עבר לאזור הקריאה (ProgressiveScroll / BlocConsumer<TextBookBloc>), "456" לא הגיע לשדה, ו-Esc כבר לא סוגר את החלון (המקלדת לא בו). במסלול ב' בלי השהיה גם "23" אבד באמצע ההקלדה: בשדה נשאר "1" ב-4/5 ב-dev וב-5/5 בענף.
- הכי טוב לשחזור בלי שום שינוי בקוד: פתיחת "שולחן ערוך, אורח חיים" מהספרייה ומיד Ctrl+O והקלדה — 10/10 ב-dev ו-10/10 בענף.
- ד': רק כשהמעבר נעשה ב-Ctrl+Tab. מעבר בטאב-בר (אירוע SetCurrentTab, כמו לחיצה) לא איבד גם ב-dev (2/2 KEPT, logs/dev_D3, dev_D4). Ctrl+Tab לפעמים לא מחליף טאב כשהפוקוס באזור הקריאה; הריצות האלה סומנו INVALID ולא נספרו (ענף 2, מועמד 1).
- מסלול ב' הראשון בענף (logs/fix_AB.log, חלק B) רץ לפני שהיה אינדקס ("אינדקס החיפוש לא קיים", אין שדה) — לא נספר; logs/fix_B.log הוא הריצה התקפה.

## למה הענף לא מספיק (מדוד, לא ניחוש)
מעקב מקומי ב-SDK (לא ב-repo; QA_TRACE_FOCUS ב-focus_manager.dart, logs/fix_trace_qafocus.txt) בענף, מסלול א':
1. בפתיחת הספר, MainWindowScreenState._handleNavigationChange.restoreFocus (main_window_screen.dart:2641) → FocusRepository.requestBookContentFocus (focus_repository.dart:283) → `node.requestFocus()` על FocusNode#8c2ce של TextBookScreen (_bookContentFocusNode). ה-Focus widget שלו עוד לא קיים (הספר בטעינה), ולכן Flutter שומר את הבקשה (_requestFocusWhenReparented).
2. החלון נפתח, הסמן בשדה, "123" נכנס.
3. הספר נטען, ה-Focus widget נבנה, ו-FocusNode._reparent ← FocusAttachment.reparent ← _FocusState.didChangeDependencies מריץ את הבקשה השמורה: הפוקוס עובר ל-#8c2ce מתחת לחלון.
אין בשלב 3 שום קריאה ל-requestFocus/requestTabContentFocus, ולכן _dialogOwnsFocus של הענף לא נבדק בכלל. הענף כן מתקן את ג' ואת ד' (שם הגניבה היא ה-pending של registerTabContentFocusRequester).

## המועמד (CANDIDATE.patch, על הענף; לא נדחף לשום ענף)
ב-requestBookContentFocus: `if (requestFocus && node.context != null && !_dialogOwnsFocus) node.requestFocus();` — לא מבקשים פוקוס על node שעוד לא מחובר, ולא מתחת לחלון פתוח. setScreenRestorer נשאר.
- 20/20 KEPT בטבלה, ואחרי Esc הספר מקבל את המקלדת: חץ למטה נשאר באזור הקריאה ו-Ctrl+F פותח את שדה החיפוש בספר (בכל הניסיונות, logs/cand_*).
- בלי חלון (מסלול N, logs/cand_N.log, 2/2): אחרי הטעינה הפוקוס באזור הקריאה, חץ ו-Ctrl+F עובדים. אחרי הטעינה הפוקוס מגיע מהקוד ב-text_book_screen.dart (~1155: requestTabContentFocus / _bookContentFocusNode.requestFocus אחרי build), כך שאין צורך בבקשה המוקדמת.
- test/core/*focus* כולל focus_repository_dialog_keeps_focus_test.dart: 39/39 עוברות עם המועמד. לא הרצתי את כל הסוויטה.
- חסר למועמד: בדיקה שנכשלת לפני (widget test: node שלא מחובר + requestBookContentFocus + חלון פתוח + mount → הפוקוס נשאר בחלון), ובדיקת Windows של החלק הנייטיבי (כמו ב-8051f).

## צעד 5 (אחרי סגירת החלון בענף)
בענף, כשהחלון נסגר ב-Esc (ג', ד'): הפוקוס חוזר לאזור הקריאה, חץ למטה עובד, Ctrl+F פותח את החיפוש בספר. בא', ב' בענף Esc לא סוגר (המקלדת כבר לא בחלון), כמו ב-dev.

קבצים: focus_8051_test.dart (ה-harness המקומי), DELAY-local.patch, CANDIDATE.patch, logs/ (שם הקובץ = build_route).
