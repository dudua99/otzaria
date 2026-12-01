# #6269 [קריסה] 0xc0000005 flutter_windows.dll+0x4e9568
filed: 2026-11-29 by app/otzaria-bot | labels: from-app,crash,platform:windows | assigned: palmoni5 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

_(ללא תיאור)_

| פרט | ערך |
|---|---|
| סוג | קריסה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (arm64) |
| מקור | אחרי קריסה |

### חתימה

```
0xc0000005 flutter_windows.dll+0x4e9568
flutter_windows.dll+0x4e9568
```

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/8328c3e0-727d-4460-b1ca-c8293ecd8915)

<!-- app-report: 8328c3e0-727d-4460-b1ca-c8293ecd8915 -->
<!-- app-signature: df352ea71c43a8a82f390f805ec7b801059cde8cd66f0ef430bc1477b360ae3d -->
<!-- app-labels: from-app, crash, platform:windows -->

## Comments
**palmoni5** 2026-11-29T12:00:
**פענוח (0.9.98+99803, ‏Windows 11 ARM64, Build 26200):**

```
flutter_windows.dll+0x4e9568  flutter::ContainerLayer::PrerollChildren+0x60
                              flow/layers/container_layer.cc:144
```
(פוענח מול ה-PDB הרשמי של המנוע ל-arm64, ‏engine deb2874. הבנייה מ-2/11 קודמת למנוע המתוקן שלנו.)

- **מה זה:** גישה לא חוקית לזיכרון בחוט הציור (raster) של המנוע, בזמן מעבר על שכבות-הבנות בעץ השכבות. כנראה שכבה שכבר שוחררה.
- **מה חסר:** אין minidump ואין פריים קורא, וב-errors.txt אין רשומה מזמן הקריסה. לכן אי אפשר לדעת איזו שכבה נפגעה ומי יצר אותה. WebView של תוסף, שכבר ידוע כבעייתי על ARM, הוא אפשרות, אבל אין לכך ראיה.
- לא נמצא issue קודם עם הפונקציה הזו.

כרגע אין מה לתקן. ה-issue נשאר פתוח, ואם יגיע דוח עם minidump באותה חתימה נחזור אליו.

