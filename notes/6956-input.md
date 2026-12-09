# #6956 [דיווח מהתוכנה] קישור של אוצריא מתוך וורד פותח את המקום הנכון, אבל החלון של אוצריא אינו עובר קדימה

### תיאור

כשלוחצים על קישור של אוצריא מתוך וורד (למשל otzaria://open/book/382?index=5387) בזמן שאוצריא כבר פתוחה, אוצריא עוברת למקום הנכון, אבל החלון שלה נשאר מאחורי וורד ואינו עובר קדימה. כשאוצריא סגורה, היא נפתחת ועולה קדימה כראוי. הבקשה: שהחלון של אוצריא יעבור קדימה בכל פתיחה של קישור. גרסת התוכנה: 0.9.98.3, חלונות. תודה רבה.

### שלבים לשחזור

1. לפתוח את אוצריא. 2. לפתוח בוורד מסמך שיש בו קישור כזה. 3. ללחוץ על הקישור בוורד. התוצאה: אוצריא מציגה את המקום, אבל נשארת מאחורי וורד.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/802facd8-1780-4b3a-ba49-cd7de675b54c)

<!-- app-report: 802facd8-1780-4b3a-ba49-cd7de675b54c -->
<!-- app-labels: from-app, bug, platform:windows -->

## Orchestrator findings (9.12, read from upstream/dev — verify yourself)
- Second instance (windows/runner/main.cpp, wWinMain `is_second_instance`): calls AllowSetForegroundWindow(running_pid), enqueues the URI to pending_external_activations.jsonl, and since 7fcbd9194c / 466c0a6d56 (ypl, 22.10, "ריבוי חלונות: העברת הרשאת העלאת החלון למנתב הקישורים") it NO LONGER calls BringWindowToFront when a URI was queued (`if (!queued_uri) BringWindowToFront(...)`). Before that change the second instance (which HAS foreground rights — launched by Word, the foreground process) raised the window itself. Strong regression candidate.
- First instance: main_window_screen.dart `_handleExternalActivationUriString` → `externalActionRaisesWindow` → `_bringWindowToFront()` → main window: `RunnerWindowChannel().raiseSelf()` (flutter_window.cpp ~1073 SetForegroundWindow(self)); view window: window.show()+focus().
- Suspects: the AllowSetForegroundWindow grant is lost before the file-watcher delivers the URI (any user input, or timing), or raiseSelf's SetForegroundWindow is refused by the foreground lock (no AttachThreadInput/ALT trick, no SW_RESTORE path), or the grant goes to the wrong pid. Reporter: works when Otzaria was closed (fresh process = foreground), fails when already running.
- Root fix must keep the multi-window intent of 7fcbd9194c (raise the TARGET window, not always the main). Possible direction: the second instance, which owns the foreground right, raises the correct target itself, or the grant is used synchronously. Decide from the code; do NOT just re-add an unconditional BringWindowToFront of the main window (it breaks the multi-window target choice the commit message describes).
- Windows-only native behaviour: the cloud cannot reproduce. Put the decision in a testable Dart/C++ unit where possible, add a test, and write in VERDICT exactly what must be verified on Windows (the PC will verify with Word).
