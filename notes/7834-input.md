# #7834 [דיווח מהתוכנה] בעיה במפרשים צורת הדף

- Labels: bug, from-app, platform:windows, area:reader
- Assignees: none
- Milestone: 0.9.99
- Created: 2026-12-20T00:12:03Z · State: OPEN
- Triage input prepared 2026-12-20 from upstream/dev ba5afee600. Verify everything yourself.

## Issue text (description part, verbatim)

### תיאור

פתחתי חומש דברים בצורת הדף וא' מהמפרשים היה מצודות (שאין על חומש) נראה שהמפרשים לחומש ולנ"ך אינם שווים וכדאי להפרידם שא' לא ישנה את השני למשל אני לומד נ"ך עם רש"י מצודות ומלבים וחומש עם רש"י רמב"ן ותרגום.
[@-mention of a GitHub user]

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

## Automated triage block in the issue body (verbatim)

**מה תואר:** בצורת הדף (טורי מפרשים) של חומש דברים נפתח מצודות (מפרש של נ"ך, שאין על חומש). המדווח מציע להפריד את בחירת המפרשים של חומש מזו של נ"ך, כדי ששינוי באחד לא ישפיע על השני. גרסה 0.9.98+99803, ויש מייל. אין צילומים ואין שלבי שחזור.

**מה נמצא:**
- הבחירה נשמרת לקטגוריה (`PageShapeSettingsManager`, `_activeConfigurationKey`), ולכן חומש ונ"ך כנראה חולקים אותה. לא אימתתי איזו קטגוריה נבחרת בפועל.
- זה אותו מנגנון ואותו תסמין כמו #7699 (פתוח): מפרשים שנבחרו לקטגוריה מופיעים בספר אחר שאין להם בו קישורים (שם: או"ח ואבן העזר).
- התיקון ל-#7699 נמצא ב-dev ולא בגרסת המדווח (`git_contains`: גרסת המדווח לא, dev כן). זה commit 255067a75deb76c2d2694218e7531926e4b53f69 (PR #7755), בקובץ `page_shape_screen.dart`, בפונקציה `_replaceUnavailableCommentators`. טור שהמפרש שלו לא מקושר לספר מקבל את ברירת המחדל של הספר, בזיכרון בלבד. מצודות בדברים אמור לא להופיע יותר.
- שני דברים שהמדווח מבקש ושלא מסופקים:
  - **הפרדת בחירה:** הבחירה השמורה עדיין משותפת לחומש ולנ"ך. המדווח לומד נ"ך עם רש"י, מצודות ומלבי"ם וחומש עם רש"י, רמב"ן ותרגום, ולכן כל מעבר ביניהם עדיין יחליף לו את הטורים.
  - **נתונים חדשים:** בדיווח אין עוד מידע מעבר לזה.

**החלטה:** כפילות של #7699. ההצעה להפרדה נכתבת בו כתגובה, כדי שהצוות יחליט אם התיקון (החלפה בזיכרון) מספיק, או שצריך שמירה נפרדת לחומש ולנ"ך.

---
<sub>בדיקה אוטומטית · דורש בדיקה · ודאות בינונית · הוחלש מ-duplicate: ודאות medium</sub>

## Comments

None.

## App report (sanitized summary)
- App 0.9.98+99803, Windows 10 Pro build 19045 x64, library v43, offline mode, locale en-US.
- Diagnostics were collected on 2026-12-18 16:46Z and the report was sent 2026-12-20. Same machine and session as #7835.
- Nothing relevant in errors.txt: plugin WebView unresponsive for `com.otzaria.links-generator`, a Flutter `DirectionalCaretMovementIntent` cast error, one indexing run.

## Classification: DUPLICATE/COVERED (symptom) + FEATURE-DECISION (separation request)
- The symptom (Metzudot, a Nach-only commentator, shown in a page-shape column on Chumash Devarim) is the same mechanism as #7699: a commentator saved for a category is applied to a book where it has no links. The fix, PR #7755 (commit 255067a75d, merged 2026-12-19), replaces such a column in memory with the book's default. It is in dev but not in the reporter's 0.9.98+99803.
- The request to keep separate selections for Chumash and Nach: on dev, "save for category" in the page-shape settings panel defaults to `_availableCategories.first` (`lib/text_book/view/page_shape/page_shape_settings_panel.dart` ~L206). That appears to be the most general category, because `_activeConfigurationKey` walks `parseCategories(...).reversed` from specific to general. So a save from Devarim likely lands on the whole Tanakh category and also affects Nach. The "בחר קטגוריה" dropdown already lets the user pick a narrower category (e.g. Torah).
- Changing the default save target, or explaining it in the UI, is a design decision and not a bug. Nobody was asked yet.

#7699 is open and assigned to dudua99, with a bot fix comment on 2026-12-18. No PR mentions 7834; not assigned.
