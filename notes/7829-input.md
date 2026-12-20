# #7829 [דיווח מהתוכנה] חלון ההודעה על הורדת הספרים

- Labels: bug, from-app, platform:windows, area:library, area:ui
- Assignees: none
- Milestone: 0.9.99
- Created: 2026-12-19T21:21:55Z · State: OPEN
- Triage input prepared 2026-12-20 from upstream/dev ba5afee600. Verify everything yourself.

## Issue text (description part, verbatim)

### תיאור

לא יודע מה לאמר, יש לזה משהו מדי צועק ai

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

### צילומי מסך

(screenshot attached in the issue — not viewed)

## Automated triage block in the issue body (verbatim)

**מה תואר:** דיווח ממשק סובייקטיבי וקצר: "חלון ההודעה על הורדת הספרים" נראה למדווח "צועק AI". אין שלבי שחזור ואין פירוט מה בדיוק נראה כך (צבעים, אייקון, ניסוח, סגנון).

**צילום המסך:** הוא חותך את שורת הכותרת בזמן עדכון ספרייה. הוא מראה את גלולת החיווי "ספרייה 93%" עם טבעת התקדמות, מעל כרטיסי "תלמוד ירושלמי" ו"תלמוד בבלי". הצילום מצביע על הגלולה, אבל לא ברור אם המדווח התכוון אליה או לכרטיס ההודעה המלא.

**מה נמצא ב-dev:**
- הגלולה נבנית ב-`lib/work_status/work_status_title_chips.dart` (`_WorkStatusChip`, שמשתמשת ב-`StatusChip` ובמחוון `LoadingIndicator.inline`).
- הכרטיס המלא ב-`lib/work_status/work_status_overlay.dart`.
- אייקון עדכון הספרייה מוגדר ב-`lib/library_update/library_update_work_status.dart`.
- לא נמצא שם סמל ניצוץ (sparkle) או גרדיאנט, שהם הסימנים הרגילים ל"מראה AI".
- לא נמצא issue קודם או PR על מראה חלון ההורדה.
- #1177 דומה רק ברעיון: מדווח שהפריע לו סמל ניצוץ בלשונית "אודות". אין קשר לחיווי ההורדה.
- לא נמצאה החלטת צוות בנושא.

**החלטה:** `needs_human`. זו הערה על מראה וטעם, ואין בה באג בקוד. אי אפשר לקבוע מה לשנות בלי לדעת מה המדווח התכוון. מפתח יכול להחליט אם לפעול, ואם צריך, לפנות למדווח בעצמו (יש מייל).

---
<sub>בדיקה אוטומטית · דורש בדיקה · ודאות בינונית</sub>

## Comments

### palmoni5 — 2026-12-20T09:25:41Z

@Nathaniel-260

## App report (sanitized summary)
- App 0.9.98+99803, Windows 10 Pro build 19045 x64, display 1366x768 @100%.
- Library v43 at report time. Per the triage, the screenshot (not viewed here) shows a library update in progress.
- errors.txt has nothing about the notice itself: GitHub API rate-limit errors on library update checks (x3), one "database is locked" during a library update on 12.12, and attached-library offer HTTP 404. Unrelated side error: `Null check operator used on a null value` at `_PluginCorrectionParagraphState._focusChanged` (`lib/plugins/view/plugin_correction_paragraph.dart:217`, x3). It also appears in the #7831 report, so it might deserve its own issue (not part of this one).

## Classification: FEATURE-DECISION (design)
The report is a subjective look-and-feel remark ("looks too AI-ish") about the library-download notice. It isn't a functional bug, and it's unclear which element is meant: the title-bar status chip "ספרייה 93%" with a progress ring (`lib/work_status/work_status_title_chips.dart`) or the full card (`lib/work_status/work_status_overlay.dart`). On 2026-12-20 09:25Z palmoni5 tagged the designer @Nathaniel-260. Nothing should be changed until the designer decides what, if anything, to change. Not assigned; no PR.
