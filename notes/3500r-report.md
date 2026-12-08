# #3500 — admin report data (fetched 8.12 by the coordinator, sanitised)

Your previous verdict (prbody/3500-fix) was NEEDS REPORT. Below is what the real report holds: description, steps, the reporter's replies (contactLog 'in'), environment, the app context at report time (open tab/book/view/search), and every distinct errors.txt entry with the head of its stack. Images cannot be opened (count only). Personal data is masked (<path>, <email>). Do NOT quote report details in a PR or issue beyond what the fix needs.

```
# report cd7b05c8-35b3-450b-9e72-bd1dd6ac2451  issue #3500  (2026-10-28T19:26Z)
REQUEST: NEEDS REPORT: בדוח cd7b05c8 (ובדוחות דומים של Ctrl+Tab/Ctrl+ספרה) — שם התוסף וגרסתו שהיה פעיל, רשימת הלשוניות הפתוחות (PDF/ספר אישי/תוסף), ובלוג/errors: האם נרשמו אירועי otzaria_host_shortcut ומצב HardwareKeyboard.logicalKeysPressed (מקש צירוף "תקוע") ברגע התקלה.
app 0.9.98+99802 windows "Windows 11 Pro" 10.0 (Build 26300) x64  trigger=manual type=bug
title: באג קיצור מקשים חזר
description: הבאג של מעבר בין טאבין על ידי קונטרול+טאב, או קונטרול+מספר כרטסיה
חזר, לפעמים עובד, לפעמים לא, לא הצלחתי למצוא חוקיות.
אולי (השערה) כאשר אחרי פתיחת התוכנה נפתחו רק תוספים או קבצי PDF, ולא נפתחו קבצי טקסט - אז זה קורה, אך לא בטוח שזה קבוע.
contactLog: 2 entries
  - out 2026-10-30T00:32: שלום,

תודה על הדיווח על הקיצור Ctrl+Tab (ו-Ctrl+ספרה) למעבר בין לשוניות. לא הצלחנו לשחזר את התקלה, ולכן נשמח לכמה פרטים:

1. כשהקיצור לא עובד, איזו לשונית פעילה: ספר PDF, ספר רגיל, או תוסף?
2. על מה לחצת לאחרונה לפני שהקיצור הפסיק לעבוד (למשל בתוך ה-PDF, בתוך תוסף, או בשדה חיפוש)?
3. אם לוחצים בעכבר על הלשונית הפעילה ואז על Ctrl+Tab, האם הקיצור חוזר לעבוד?
4. האם היה פתוח באותו זמן חלון נוסף של אוצריא?

תודה רבה,
צוות אוצריא
  - in 2026-10-30T07:36: ב"ה

1. לי אישית קרה כשהיה ספרים אישיים או תוספים.
2. אאל"ט בתוסף, אבל ניסתי לעבור ידנית לכרטיסיות אחרות, ללחוץ - שום דבר לא
עזר.
3. לא
4. לא

הבעיה בבאג הזה - שהוא מתעתע, לפעמים מפסיק לעבוד, ואז פתאום כן.
זה היה ככה גם בעבר כשהיה את הבאג הזה, בלי שום חוקיות נראית לעין
files: images=0 minidump=no
diag collectedAt 2026-10-28T19:24:34.692366Z  topKeys: collectedAt, appInfo, system, state, startupTimeline, context
app: {"fullVersion": "0.9.98+99802", "installType": "allUsers", "elevated": false, "previousVersion": "0.9.98+99800", "updatedAt": "2026-10-27T05:38:20.635729Z"}
library: {"version": "34", "totalBooks": 11328, "personalBooks": 17, "pdfBooks": 55, "attachedLibraryCount": null}
system: {"platform": "windows", "osVersion": "\"Windows 11 Pro\" 10.0 (Build 26300)", "arch": "x64", "processAbi": "windows_x64", "processors": 8, "dartVersion": "3.13.5", "locale": "he-IL", "locales": ["he-IL", "he", "en-US", "en"], "textScaleFactor": 1, "displays": [{"width": 1920, "height": 1080, "devicePixelRatio": 1.25, "refreshRate": 60}], "views": [{"physicalWidth": 1920, "physicalHeight": 1020, "devicePixelRatio": 1.25}]}
state: {"portable": false, "offlineMode": false, "crashReportMode": "ask"}
context: {"screen": "settings", "tabs": 4, "tabsByType": {"ToolTab": 2, "PdfBookTab": 1, "TextBookTab": 1}, "currentTab": "PdfBookTab", "currentTitle": null, "plugins": []}
startupTimeline (last 12):   pluginSystemBloc: @400ms 2ms |   pluginSafeMode: @483ms 0ms |   compactCacheDb: @483ms 0ms | Marks: |   bootstrapDone: @377ms |   bootstrapReady: @377ms |   appBuild: @394ms |   mainScreenInit: @398ms |   reveal:immediate:Null: @427ms |   reveal:contentShown: @427ms |   reveal:firstFrame: @461ms |   presentMainWindow: @461ms
errors.txt: 3 blocks, 1 distinct

--- x2  2026-10-27T07:58:52 .. 2026-10-27T08:20:45  Indexing run | 
Duration: 736s
Completed: true
Processed: 11233/11233
Indexed: 11233
Failures: 0
Retryable: 0
Warnings: 0
```
