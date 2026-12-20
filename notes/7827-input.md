# #7827 [דיווח מהתוכנה] הביאור הלכה נפתח בסימן א

- Labels: bug, from-app, platform:windows, area:reader
- Assignees: none
- Milestone: 0.9.99
- Created: 2026-12-19T20:42:49Z · State: OPEN
- Triage input prepared 2026-12-20 from upstream/dev ba5afee600. Verify everything yourself.

## Issue text (description part, verbatim)

### תיאור

כשפותחים משנ"ב בסימן כלשהו הביאור הלכה בצד נפתח בסימן א', ורק כשמתחילים לגלול את המשנ"ב אז גם הביאו"ל עובר לאותו סימן.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.99+99900 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 22631) (x64) |
| מקור | ידני |

### צילומי מסך

(screenshot attached in the issue — not viewed)

## Automated triage block in the issue body (verbatim)

**מה תואר:** פתיחת משנה ברורה בסימן כלשהו פותחת את הביאור הלכה בצד (חלונית מלווה) בסימן א'. הביאור הלכה עובר לסימן הנכון רק אחרי שמתחילים לגלול את המשנ"ב. גרסה 0.9.99+99900, Windows. אין שלבי שחזור ואין diagnostics. הגרסה לא זוהתה, ולכן `src/` הוא dev.

**מה נמצא:**
- לא נמצא issue או PR קיים על התסמין הזה. חיפשתי ב-`issues_all.md` וב-`search_issues`, ו-`prs_open.md` ריק מנושא זה. הקרובים הם #6609 (הוספת הלחצן והפתיחה המשותפת, הושלם) ו-#5755 (בקשה אחרת).
- הפתיחה המשותפת: `withCompanionPane` ב-`lib/text_book/companion/companion_books.dart` יוצר `createCompanionTab`. הוא מחזיר `TextBookTab(book: book, index: 0)`, כלומר החלונית המלווה תמיד מתחילה בשורה 0, שהיא סימן א'.
- המיקום נקבע רק על ידי `CompanionBookSync` ב-`companion_book_sync.dart`. הוא מנסה ליישר כבר בבנאי (`alignNow`), אבל בלי פתרון מיידי נשארת החלונית בשורה 0. הסיבות האפשריות:
  - `_resolveCompanionLine` מחזיר `null` כשהמצב עדיין לא `TextBookLoaded`, או כשהקישורים (`linksByLine`) והתוכן העניינים עוד לא נטענו.
  - `_syncTo` קורא ל-`companion.lines.scrollToLine` לפני שהחלונית המלווה נטענה.
  - ניסיון נוסף נעשה רק כשהנתונים משתנים (`_retryCurrentLine`), או בתנועת גלילה ראשונה. זה מתאים לתיאור: "רק כשמתחילים לגלול".
- לא הצלחתי לאמת את הסיבה בלי הרצה, ולכן ההשערה לא מוכחת.
- ב-dev יש תיקונים קרובים בסנכרון (`a18785aeb`, `13ed4e4d8`, `745201c8` ועוד), אבל אף אחד לא מטפל בנקודה הזו. לא נמצא תיקון שמכסה בדיוק את התיאור.

**החלטה:** באג שלא טופל וברור מספיק למפתח (הסבר ומיקום בקוד), לכן פותחים issue. לא נשלחות שאלות.

---
<sub>בדיקה אוטומטית · דורש בדיקה · ודאות בינונית</sub>

## Comments

None.

## App report (sanitized summary)
- App 0.9.99+99900 (updated from 0.9.98+99803 on 2026-12-18), Windows 11 Pro build 22631 x64, 8 GB RAM, display 1920x1080 @150%.
- Library v44 (11,723 books; 1 attached library).
- Context when reporting: 9 tabs; active tab `CombinedTab` (split view). Readers: Mishna Berura (text, 18,119 lines, 7 commentators) + Biur Halacha (text, 5,736 lines).
- `recentBookOpens`: Mishna Berura (id 3860) and Biur Halacha (id 3859) were opened together three times (20:13, 20:26, 20:31 UTC), every time `outcome: loaded` in 55–507 ms. This is the companion pair being opened.
- errors.txt: nothing relevant. There is one attached-library offer HTTP 404 and one finished indexing run. No hang.

## Classification: BUG
Clear, reproducible-sounding reader bug in app code, with no maintainer decision needed. Opening Mishna Berura at siman N opens the Biur Halacha companion pane (`withCompanionPane` → `createCompanionTab` → `TextBookTab(book: book, index: 0)`) at line 0, which is siman 1. Only the alignment by `CompanionBookSync` should move it, and per the report it moves only after the user scrolls the primary pane. No existing issue or PR covers this. No upstream PR or branch mentions 7827, and nobody is assigned.

## What to do
- Code: `lib/text_book/companion/companion_book_sync.dart` (`CompanionBookSync` constructor, `_onPrimaryPosition`, `_retryCurrentLine`, `_syncTo`, `_resolveCompanionLine`), and `lib/text_book/companion/companion_books.dart` (`createCompanionTab`, `withCompanionPane`).
- Mishna Berura → Biur Halacha syncs by base links (`linksByLine`). Since 745201c873 (04.12, palmoni5), heading-based sync (`syncsByHeadings`) is used only for Pri Megadim.
- Strong regression candidate (unverified, confirm with `git log -p`): c7725af029 (palmoni5, "יישור הספר השני כשהוא מסיים להיטען") added a companion-bloc subscription that re-scheduled the alignment once the companion finished loading (`_companionLoaded`). 13ed4e4d88 (ypl, 04.12, "שמר זהות חלונית ועוגני קריאה בסנכרון ספרים נלווים") replaced it with a subscription that exists only `if (byHeadings)` and listens to the companion TOC. So for links-based pairs, nothing re-aligns when the companion pane finishes loading after the target was resolved.
- Related point: `_syncTo` sets `_lastCompanionLine = target` before `companion.lines.scrollToLine(target)` has any effect. If that first scroll is a no-op because the companion list isn't attached or loaded yet, a later retry to the same target returns early (`target == _lastCompanionLine`). Only a primary scroll to a different line moves it, which matches "only when I start scrolling".
- Also check: `_retryCurrentLine` does nothing while `_generation == 0`; the links-window load of the primary (`partiallyLoaded`); and that `alignNow` is true for a fresh open.
- Failing test (in `test/text_book/companion/companion_book_sync_test.dart`): primary opened at a deep line (siman > 1), with the companion bloc still loading when the target resolves. After the companion emits `TextBookLoaded`, with no primary scroll at all, the companion should end up at the resolved line (not 0). The test must fail on current dev.
- Constraints: root fix of the sync, not a delay or a workaround. Keep 13ed4e4d88's intent (pane identity and anchors preserved when panes only swap roles, `alignNow: false`). No new user setting. Tests must fail before the fix and pass after it. Run the companion and tabs suites.
