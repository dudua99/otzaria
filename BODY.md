# audit22 — closing comments (ready to post) and full per-issue evidence

## #7907 — CLOSE-FIXED

(בוט) הכותרת שחוזרת על שם המפרש בכל פסקה בחלונית המפרשים כבר תוקנה בגרסת הפיתוח: כותרת זהה לקודמת מוסתרת (#5098), ושם המפרש לא חוזר בכותרת הפסקה (#6096). התיקונים לא נכללו בגרסה 0.9.98.3 שמותקנת אצלך, והם ייכנסו בגרסה 0.9.99. כותרת תמשיך להופיע רק כשהמיקום משתנה, למשל "סעיף קטן" חדש. תודה על הדיווח ועל הצילום!

## #7923 — CLOSE-FIXED

(בוט) תוקן ב-#7954, והתיקון ייכנס בגרסה 0.9.99. שגיאה על ספר שחסר בקובץ כותרות מופיעה עכשיו בשורה אחת לכל ספר, עם מספר הכותרות שלא נקלטו, גם בהוספת ספרים מתיקייה וגם מתפריט הוספת הכותרות. רשימת השגיאות כבר לא נעלמת אחרי כמה שניות, והיא נשארת עד שסוגרים אותה בכפתור "סגור". הסיבה לשגיאות עצמן מטופלת בנפרד ב-#7924.

## #7984 — CLOSE-FIXED

(בוט) זה כבר קיים בגרסת הפיתוח (PR #5125) ויגיע בגרסה 0.9.99. הקיצור Ctrl+Shift+L (או כפתור הניווט) פותח את חלונית הניווט כשהסמן כבר בשדה "איתור כותרת", בספרים וגם ב-PDF. אפשר מיד להקליד, לעבור בין התוצאות בחיצים, לפתוח עם Enter, ו-Esc מנקה את השדה.

## #7974 — only if the maintainers decide NOT to add a dedicated shortcut

(בוט) המתחזק כתב שמקש Enter לבדו אינו מתאים לכאן. כבר היום אפשר לערוך את החיפוש בלי עכבר: אחרי החיפוש לוחצים Tab (בדרך כלל פעמיים) עד שהמסגרת עומדת על שורת מילות החיפוש למעלה, ואז Enter או רווח, ונפתח חלון "ערוך חיפוש". זה עובד גם כשאין תוצאות וגם כשיש. אם יוחלט להוסיף קיצור ייעודי, ייפתח על כך issue נפרד.

---
# Per-issue evidence

### #7907 כותרות חוזרות בכרטסיית המפרשים (0.9.98+99803)

#### Symptoms
1. בלשונית המפרשים כל פסקה מקבלת כותרת עם שם המפרש, גם כשהפסקאות הן של אותו מפרש. המדווח מבקש להסתיר אותה.
2. אחרי עדכון (ח' טבת) עדיין קורה. המדווח אישר (22.12): גרסה 0.9.98.3, החלונית שבצד, אצל כל המפרשים, וחוזר "שם המפרש עצמו".

#### Evidence
- כותרת זהה לקודמת מוסתרת: ea88ba167 (#4616/#4963, PR #5098). `lib/text_book/utils/commentary_title_visibility.dart:46` (`commentaryTitleRepeatsPrevious`), ומשמש ב-`lib/text_book/view/commentary_list_items.dart:275`.
- שם המפרש יורד מכותרת המקטע: c6da175b5 (#3599, PR #6096), ב-`commentary_list_items.dart:315` (`commentaryTitleWithoutBook`).
- ב-PDF: dc779c5ba (#7621, PR #7628). בהצצה מרחפת: c7f48dbbb (#7729).
- כל אלה **לא** נמצאים ב-0.9.98.3+809 (`merge-base --is-ancestor` נכשל) ונכנסים ב-0.9.99. זה מסביר למה המדווח, שנמצא על 0.9.98.3, עדיין רואה את הבעיה.
- prbody/7907-fix: בדיקה על ספרייה אמיתית (v41) עם הקוד של dev. אצל רש"י, רמב"ן, אור החיים ואחרים יש כותרת אחת לכל פסוק או סעיף. כותרת בכל פסקה נשארת רק כשהמיקום משתנה בכל פסקה (למשל "סעיף קטן" בכף החיים), ואז היא מציגה מיקום ולא שם מפרש.
- פער קטן שלא נוגע לדיווח: בחלונית המפרשים של PDF, כותרת מיקום חדשה עדיין כוללת את שם המפרש (`pdf_commentary_panel.dart`). המדווח לא משתמש ב-PDF.

#### Deciding maintainer quote
אין תגובת מתחזק. dudua99 (בוט, 22.12): "זו ההתנהגות של הגרסה הרשמית 0.9.98.3, והיא כבר תוקנה ב-dev… לא נדרש PR נוסף לדיווח הזה."

#### Verdict
CLOSE-FIXED — מה שהמדווח אישר שהוא רואה (שם המפרש חוזר בחלונית שבצד, ב-0.9.98.3) תוקן ב-dev (#5098, #6096) ויגיע ב-0.9.99.

#### Closing comment
(בוט) הכותרת שחוזרת על שם המפרש בכל פסקה בחלונית המפרשים כבר תוקנה בגרסת הפיתוח: כותרת זהה לקודמת מוסתרת (#5098), ושם המפרש לא חוזר בכותרת הפסקה (#6096). התיקונים לא נכללו בגרסה 0.9.98.3 שמותקנת אצלך, והם ייכנסו בגרסה 0.9.99. כותרת תמשיך להופיע רק כשהמיקום משתנה, למשל "סעיף קטן" חדש. תודה על הדיווח ועל הצילום!

---

### #7923 שגיאות ביבוא קבצים אישיים (0.9.98+99803)

#### Symptoms
1. רשימה ארוכה של שגיאות זהות, שורה לכל כותרת, ובסוף "ועוד 87". המדווח מבקש סיכום, כמו "XX כותרות לספר נתיבות שלום לא נמצאו".
2. ההודעה נעלמת אחרי כמה שניות, ואין דרך לחזור אליה ולקרוא.
3. דרך תפריט "הוספת כותרות" מופיעה הודעה אחת, ודרך "הוספת ספרים" (כשקובץ הכותרות נמצא באותה תיקייה) מופיעה הרשימה הארוכה.

#### Evidence
- 1 ו-3 תוקנו ב-d16708630 (PR #7954, merge 7885b7fd3). זה רק ב-0.9.99. `SettingsMessages.headingsBookNotFound` (`lib/core/messages/settings_messages.dart:103`) מחזירה שורה אחת לכל ספר עם מספר הכותרות. משתמשים בה גם בסריקת התיקייה (`lib/user_content_import/services/user_sidecar_sync.dart:245`) וגם בתפריט (`user_content_importer.dart:435`), ולכן שני המסלולים מציגים עכשיו את אותו נוסח.
- 2 תוקן ב-34a469b6e ו-f679e319f (אותו PR). ב-`lib/core/ui_snack.dart:80`, שגיאה של כמה שורות נשארת עם כפתור "סגור" (שורה 665) עד שסוגרים אותה.
- ה-QA (prbody/7923-qa) עבר: הבדיקות נכשלות לפני התיקון ועוברות אחריו, צילומים אמיתיים.
- שורש הבעיה, ספר אישי שנשמר במסד, מטופל בנפרד ב-#7924. זה מחוץ לדיווח הזה.
- ב-PR היה "Fixes #7923", אבל המיזוג היה ל-dev, ולכן ה-issue לא נסגר אוטומטית.

#### Deciding maintainer quote
אין תגובת מתחזק. dudua99 (21.12): "התיקון ב-#7954."

#### Verdict
CLOSE-FIXED — שלושת החלקים תוקנו ב-#7954 (0.9.99): שורה אחת לכל ספר עם מספר הכותרות, הרשימה נשארת עד שסוגרים אותה, ושני המסלולים מציגים את אותו נוסח.

#### Closing comment
(בוט) תוקן ב-#7954, והתיקון ייכנס בגרסה 0.9.99. שגיאה על ספר שחסר בקובץ כותרות מופיעה עכשיו בשורה אחת לכל ספר, עם מספר הכותרות שלא נקלטו, גם בהוספת ספרים מתיקייה וגם מתפריט הוספת הכותרות. רשימת השגיאות כבר לא נעלמת אחרי כמה שניות, והיא נשארת עד שסוגרים אותה בכפתור "סגור". הסיבה לשגיאות עצמן מטופלת בנפרד ב-#7924.

---

### #7984 — קיצור ישיר לחיפוש בכותרות הניווט
#### Symptoms
1. Shortcut that goes straight to the heading-search field in the navigation pane.
2. Type to filter, arrows to move between results, Enter to open, Esc to exit.
#### Evidence
1. FIXED on dev: d7948ffdef PR #5125 (merge 5cbe43918e, 16.11), not in 0.9.98.3+809 → 0.9.99. Ctrl+Shift+L (or the nav button) opens the pane with focus already in "איתור כותרת": lib/text_book/view/text_book_screen.dart:644-660 `_focusActiveTabSearchField`, :2954 `resolveLeftPaneSearchFocus` (wide screens; on narrow screens intentionally no focus to avoid the soft keyboard). PDF too (toggleNavPaneNotifier → _setLeftPaneVisibility). Tests on dev: text_book_left_pane_focus_width_test, pdf_restored_search_pane_test (93/93 pass per prbody/7984-fix).
2. Typing filters; arrows move (toc_navigator_screen_test); Enter opens highlighted entry (toc_navigator_screen.dart onSubmitted → _openHighlightedEntry); Esc clears the field (NavPanelSearch.handleFieldKey). Small gap: in a docked pane Esc does not move focus back to the book text — minor, not requested by maintainers.
#### Deciding maintainer quote
palmoni5 (21.12 18:38Z): "כמדומה שלא רלוונטי לצורה שבה זה ייראה בגרסה הבאה, שבה המיקוד כבר יהיה בשדה החיפוש"
#### Verdict
CLOSE-FIXED — Ctrl+Shift+L opens navigation with focus in the heading search (PR #5125, ships in 0.9.99).
#### Closing comment
(בוט) זה כבר קיים בגרסת הפיתוח (PR #5125) ויגיע בגרסה 0.9.99. הקיצור Ctrl+Shift+L (או כפתור הניווט) פותח את חלונית הניווט כשהסמן כבר בשדה "איתור כותרת", בספרים וגם ב-PDF. אפשר מיד להקליד, לעבור בין התוצאות בחיצים, לפתוח עם Enter, ו-Esc מנקה את השדה.

---

### #7974 — מקלדת ל"ערוך חיפוש" כשאין תוצאות
#### Symptoms
1. When a search has no results, "ערוך חיפוש" needs the mouse; reporter asks Enter to reopen the search dialog (repeat of #6159, closed NOT_PLANNED).
#### Evidence
1. Enter itself: not implemented, and rejected by palmoni5. A keyboard way already exists on dev (and is independent of results): after search focus is in the tab content; Tab → "הצג ניווט", Tab → query bar `OtzariaSearchDisplayBar` (tooltip 'ערוך חיפוש', onTap: onEditSearch) lib/search/view/search_results_layout.dart:431-434 → Enter/Space opens the edit dialog (`_openEditDialog`, lib/search/view/tantivy_full_text_search.dart:282,323). Further Tabs reach the empty-state button lib/search/view/tantivy_search_results.dart:218.
   Proven by widget test in prbody/7974-fix (wip/fix-7974 @1d1c30d45, LTR/RTL, 1400/700 widths). Caveat: exact Tab count not verified in the real full window (REAL-APP-CHECK pending).
   No dedicated "edit search" shortcut exists (Ctrl+F does nothing on the search tab; Ctrl+Shift+F opens a NEW search tab).
   Bot answer with Tab-Tab-Enter already posted 22.12 05:16Z.
#### Deciding maintainer quote
palmoni5 (21.12 18:49Z): "אנטר איננו נכון. אולי קיצור ייעודי, אם לא קיים"
#### Verdict
CLOSE-ANSWERED — Enter rejected by palmoni5; a keyboard path exists (Tab, Tab, Enter on the query bar). If owners still want a dedicated shortcut, that is a new owner decision (options in prbody/7974-fix VERDICT).
#### Closing comment
(בוט) המתחזק כתב שמקש Enter לבדו אינו מתאים לכאן. כבר היום אפשר לערוך את החיפוש בלי עכבר: אחרי החיפוש לוחצים Tab (בדרך כלל פעמיים) עד שהמסגרת עומדת על שורת מילות החיפוש למעלה, ואז Enter או רווח, ונפתח חלון "ערוך חיפוש". זה עובד גם כשאין תוצאות וגם כשיש. אם יוחלט להוסיף קיצור ייעודי, ייפתח על כך issue נפרד.

---

### #1478 — "כמות לא נורמלית של הגדרות מיותרות לגמרי" (Y-PLONI)

#### Symptoms
1. Screenshot: the "תצוגת הטקסט" settings card showed a large matrix of toggles (per Y-PLONI's own audit 3.11) — too crowded.
2. Request (Y-PLONI 24.9): "חייבים להעיף הגדרות!!!" — remove settings, app is for non-technical users.
3. Side suggestions: fewer rows / popup (YMP112), settings as a tab in the reader (avtsye).

#### Evidence (upstream/dev f4a5074dc)
1. Simplified: c0a77401b4 (palmoni5, 13.10, "issue #1478") replaced the combo matrix with named collapsible cases (במפרשים/בהעתקה/בייצוא ובהדפסה/בתצוגת טורים/בתנ"ך) + "התאמה מתקדמת..." — lib/settings/tabs/text_display_settings_section.dart:122-187. Contained in 0.9.98.3+809.
   05120e3f59 (mmichaelush, 10.11): "התאמות נוספות" is an ExpandableCard closed by default (`_advancedOpen = false`, lines 66, 107-118) — dev only, ships in 0.9.99. Default view = root profile rows + one collapsed header.
2. Not done by design: no capability was removed (dudua99 14.12: "לא הוסרה אף יכולת"). Removing requires a decision which nobody made.
3. Popup was rejected in Y-PLONI audit ("העברת אותו תוכן לפופאפ לבדה אינה פותרת את העומס"); reader-tab idea: reader quick panel exists separately (not checked further).

#### Deciding maintainer quote
palmoni5 22.9: "כולם נצרכים". Y-PLONI 24.9: "חייבים להעיף הגדרות!!!". Y-PLONI audit 3.11: "להשוות תחילה את המסך העדכני לצילום ולבחון אם הפישוט הקיים מספק… הסרת הגדרות דורשת הכרעה אילו יכולות מבטלים". No later reply from Y-PLONI after the 14.12 status.

#### Verdict
KEEP — the screen in the screenshot was simplified (c0a77401b4 in 0.9.98.3, collapsed-by-default 05120e3f59 in 0.9.99), but the reporter's actual ask (remove settings) is an open maintainer disagreement; needs Y-PLONI to confirm the new screen suffices (then close) or name settings to drop.

---

### #2835 — opening commentaries-below with a single click (request: double-click)

#### Symptoms
1. A single click on a paragraph in "commentaries below" opens/closes the commentaries right away, so an accidental click or a text-selection attempt toggles them.
2. Request: open them only on a double click (or some other deliberate action).

#### Evidence
1. Partly fixed on dev only (NOT in 0.9.98.3+809): 5f8f92e5d0 "preserve short mouse text selections (refs #2835)" changes the drag threshold in lib/text_book/view/selection/enhanced_gesture_detector.dart, so a short mouse selection is no longer treated as a click. Ships in 0.9.99.
   Accidental plain clicks still toggle: on upstream/dev the onSingleTap handler still changes the selected index (lib/text_book/view/combined_view/combined_book_screen.dart:3371-3400+).
2. Not implemented. No commentary arrow or chevron exists on dev (`git grep ExpandingChevron/commentaryOpensOnTextTap` finds nothing). PR #5688 (arrow + setting) and PR #7307 (arrow only, no setting) are not merged. Earlier worker branch prbody/2835-fix (arrow + setting) was READY but never landed.
   The maintainers disagree: palmoni5 and Nathaniel-260 approved the arrow without a setting, Y-PLONI warned it would be a serious regression, and there was no final decision. #7307 keeps the text click unchanged, which should answer Y-PLONI's regression concern, but it has not been reviewed or merged yet.

#### Deciding maintainer quote
Y-PLONI 11.12: "טופל חלקית ב־dev (עדיין לא שוחרר): סף הגרירה בעכבר שונה כך שבחירת טקסט קצרה לא נחשבת ללחיצה (5f8f92e5d0). הבקשה עצמה (לחיצה כפולה או חץ במקום לחיצה בודדת) לא מומשה."

#### Verdict
KEEP — the request itself (an arrow or double click instead of a single click) is not on dev; PR #7307 is waiting for maintainer review. Only the short-drag part is fixed (5f8f92e5d0, 0.9.99).

---

### #4278 — several bugs (forum)

#### Symptoms
1. The Settings page jitters during very slow scrolling. The reading-settings panel (the one opened next to the X) jitters too.
2. In PDF, the whole page jumps for a long time, especially when zoomed in.
3. Ctrl+1..9 stops at 9, and Ctrl+9 goes to the last tab, so there is no way to reach tab 12.

#### Evidence
1. Not fixed, and no reproduction. No commit on dev references #4278 (`git log --grep=#4278` is empty). Both settings surfaces go through lib/settings/widgets/settings_tab_scroll_view.dart. The edge-overscroll fix c596a61 predates the report. Needed from the reporter: version, input method and a recording (see yom-chadash 28.11).
2. Not fixed, and no reproduction (same as 1). No PDF zoom commit is tied to this issue.
3. Intended behaviour. lib/shortcuts/keyboard_shortcuts.dart:740 has `targetIndex = digit == 9 ? tabCount - 1 : digit - 1`, which works like browsers. Any tab can be reached with Ctrl+Tab / Ctrl+Shift+Tab or with tab search (Ctrl+Shift+A). Maintainers agreed to close this part.
Maintainers also asked to split 1 and 2 into separate issues. That has not been done: no new issue is referenced in the thread.

#### Deciding maintainer quote
YMP112 26.11: "לפצל ל-(1) ול-(2), ולסגור את (3) כהתנהגות מכוונת?" — palmoni5: "כן"

#### Verdict
KEEP — the settings jitter and the PDF zoom jumps are unfixed and unreproduced (waiting for the reporter's version, input method and a recording). The maintainer-approved split into separate issues has not been done yet. Only item 3 is answered (intended behaviour).

---

### #5538 — ביצועי PDF (issue מעקב / epic, yom-chadash)

#### Symptoms (sub-requests, from body checkboxes + 28.11 status)
1. 39 original tasks (R01–R10, E01–E12, Q01, S01–S17…) — marked [x] by author as implemented (mostly in pdfrx package, merged upstream pdfrx 3.2.0 / #870–#880).
2. Adopt pdfrx 3.2.0 in the app (fork pin, Flutter 3.47.9).
3. M01 — release/profile baseline measurements on real corpus + device matrix.
4. M02 — app policy for optional APIs: `useCompactText`, `maxResults`/pagination for in-PDF search.
5. Q02 — physical QA: devices, printer, sleep/resume, release bundle.
6. S02 (app side) — late missing-font events after initial open must trigger font load + reopen of the affected doc only.
7. T01–T10 follow-ups (relayout scans, chunked search, cooperative export T03, HTTP validator T04, Web font T05, index backpressure T06, Web ranges T07, Web metadata T08, a11y cache T09, E11 goToPosition T10).

#### Evidence (upstream/dev f4a5074dc)
1. Author's own status (body top, 28.11): "39 המשימות המקוריות… קיימות כמימוש; ארבע נותרו חלקיות: M01, M02, Q02, S02". espresso3389 26.11: released in pdfrx 3.2.0.
2. Done (0.9.99 only, after the 2.11 release): #6126 merged 27.11; on dev pubspec.yaml:228-231 pdfrx overridden to Otzaria/pdfrx@b6f53307 (857142f2cd, 22.12).
3. Not done: no measurement commits/results on current HEAD; body: "קורפוס אמיתי… מדידות profile/release ומטריצת מכשירים עדיין פתוחים".
4. Not done: `useCompactText` not referenced anywhere in lib/ (git grep empty); maxResults only passed through in lib/pdf_book/utils/centered_text_search_session.dart:248, no app policy chosen.
5. Not done: physical device/printer/sleep QA — no record of it in the thread.
6. Fixed on dev (0.9.99 only): lib/pdf_book/utils/pdf_font_fallback.dart:149-170 now listens to `PdfDocumentMissingFontsEvent` for the document's lifetime, loads fonts and reopens only that doc, keeping position — f18aadeb52 (2.12), #6582 (494f1fa43a), refined 0e9f05a3f6/8149bb5910 (21.12, #7931). Not in 0.9.98.3+809.
7. Partly on dev (0.9.99): T03 cooperative export → #6581 (97a554cac1); T06 index backpressure → #6580 (9347226f73); fork pin with package fixes → #6579 (122ffa161f). Checkboxes T01–T10 in body still all unchecked; package-side T01/T02/T04/T05/T07–T10 not verifiable here (no network to the fork).

#### Deciding maintainer quote
None closing it. Body (closure rule): "סגירתו צריכה להתבסס על תיקונים, בדיקות ותוצאות השוואתיות, ולא על סיום רשימת רעיונות." Y-PLONI 23.11: "ציין כאן, בצורה מתומצתת, מה נותר לביצוע." Bot unassigned Y-PLONI 17.12 (no closing PR).

#### Verdict
KEEP — umbrella still has open items: M01 measurements, Q02 physical QA, M02 search policy (useCompactText/maxResults undecided), and unchecked T01–T10 (only T03/T06/S02 app-side landed on dev, 0.9.99).

---

### #6033 — hidden commentary markers come back in another book

#### Symptoms
1. Hiding the commentary markers in the display panel does not carry over: when switching to another book, the markers are back.

#### Evidence
1. Intended behaviour on dev and unchanged. The display panel sends ApplyDisplayPatch with persistToBook (lib/text_display/view/text_display_bar_button.dart:341-346, 407-411). The panel footer says so explicitly (text_display_bar_button.dart:440-442): "השינויים חלים על כרטיסייה זו בלבד; ציוני המפרשים נשמרים לספר" / "השינויים נשמרים לספר זה". The global default is in Settings → text display.
   The proposed UX fix, PR #6368 (a "הגדרות לכל הספרים" button in the panel), is NOT on dev (`git grep "הגדרות לכל הספרים" upstream/dev` finds nothing). It is a draft waiting for a scope decision.

#### Deciding maintainer quote
Y-PLONI 14.12: "ההתנהגות הזו מתוכננת ... #6368 מטפל בכך ... ה־PR עדיין טיוטה, וממתין להכרעת היקף."

#### Verdict
KEEP — the behaviour is by design, but the maintainer tied the issue to draft PR #6368 (a "settings for all books" button), which is not merged and is waiting for a scope decision.

---

### #6793 — people don't know reports can be sent by phone or offline

#### Symptoms
1. People don't know reports can be sent by phone.
2. People don't know the offline gemach program by R' Yehuda Zaks collects and sends reports.
3. Request: write this clearly in Settings next to report sending.
4. Request: a mandatory explanation window at install, in the next version.

#### Evidence
1. Not a gap to fill: palmoni5 said they want to cancel the phone channel ("דרך הטלפון אנו בכלל רוצים לבטל"). Nothing to implement.
2. Addressed on dev only (not in 0.9.98.3+809, so it ships in 0.9.99) by a "הידעת?" tip:
   - LiveTipId.offlineReportsHint (lib/tour/models/live_tip.dart:197-205), scheduled from the 4th launch (lib/tour/bloc/tour_cubit.dart:41).
   - Text: report without a connection, save for later sending through "עדכוני אוצריא", or download it to send from a connected computer.
   - Added in 985cc24b2 (#6274) and merged with the offline hint by Y-PLONI in b56d415b93 / 31b666dd6e ("Refs #6793", 13.12).
3. Partly done. The report-queued message points to "עדכוני אוצריא" (settings_catalogs.g.dart:470), and the report panel shows "הועבר לשליחה דרך עדכוני אוצריא" (lib/settings/panels/report_panel_widgets.dart:198). There is no permanent explanation line next to report sending.
4. Not implemented, and no maintainer agreed to it. palmoni5 was undecided even about the tip and tagged Nathaniel-260, who has not answered.

#### Deciding maintainer quote
palmoni5 6.12: "אולי טיפ הידעת על האופליין. ואולי לא? @Nathaniel-260 דרך הטלפון אנו בכלל רוצים לבטל"

#### Verdict
KEEP — Y-PLONI added the offline "הידעת?" tip (b56d415b93, 0.9.99), which covers palmoni5's suggestion. Still open: Nathaniel-260's answer, and the requested settings text and install-time window. Likely closable once maintainers confirm the tip is enough.

---

### #6826 — scrollbar moves for no reason (reopen of #4173)

#### Symptoms
1. The scrollbar thumb still jumps or moves by itself (same as #4173), in the build the reporter had in early December.

#### Evidence
1. The #4173 fixes are on dev only, NOT in 0.9.98.3+809:
   - 5f5aceb486 (9.11, side-tabs column)
   - c57728319c (19.11, PR #5586, thumb moves on tab switch)
   - ea5658c5fa (25.11, estimate refresh does not drop measurements)
   Y-PLONI says the reporter still saw the problem in a build that included them. No later commit on dev targets this symptom: since 7.12 the scrollbar commits are for other issues (#7922, #7500, #7279, #7728). There is no reproduction or report attachment. I can't confirm the cause and won't guess it.

#### Deciding maintainer quote
Y-PLONI 22.12: "תוכל לשלוח שוב דיווח, כדי לקבל את הדוחות העדכניים? ... אנא סגור את הissue הזה לאחר הדיווח החדש."

#### Verdict
KEEP — waiting for the reporter (menase-laazor) to send a new in-app report. After that, the maintainer asked the reporter themselves to close it.

---

### #6987 — עדכון תלויות (palmoni5, תזכורת לפני 0.9.99)

#### Symptoms
1. Before releasing 0.9.99: update pins of all repos/forks we use.
2. Check updates for all packages used.
3. Explicit rule: do not close before the new version is released.

#### Evidence (upstream/dev f4a5074dc)
1. Ongoing, many commits 10.12–22.12 (all 0.9.99 only): cbfcb29bfb/0a821add13 forks back to pub.dev or rebased; e8fbb9c63c pdf/printing back to pub.dev (#7800); 87eef837cc search engine pinned 7.6.2; a80c4b411c flutter_inappwebview fork 221e46ed (22.12); 857142f2cd pdfrx fork pin (22.12); 1b20b60960 sentry/flutter_svg/file_picker/etc.
   Still git-pinned forks in pubspec.yaml on dev: otzaria_icons, window_manager, flutter_spinbox, flutter-quill, flutter_inappwebview, timezone (labs), characters/collection (core), irondash, flutter_local_notifications_windows, dart_pdf (override, line 221), pdfrx (228), flutter_widget_from_html — need a final re-check at release time.
2. Earlier worker (prbody/6987s14b, 15.12) `pub outdated`: flutter_local_notifications 23.2.0, zstandard 1.6.0, screen_retriever 0.4.2 (major) were available then — not re-run now (no network).
3. 0.9.99 not released yet (last tag 0.9.98.3+809).

#### Deciding maintainer quote
palmoni5 (body): "אין לסגור issue זה לפני הרצת הגרסה החדשה". Y-PLONI 12.12: "רוב הforks שלנו טופלו, עודכנו, ואם היה ניתן - הוחזרו למקור."

#### Verdict
KEEP — release checklist item; maintainer forbids closing before 0.9.99 is released, and final pin/outdated check is still due at release time.

---

### #7033 — workspace ("שולחן עבודה") name in the top bar; open according to the Windows virtual desktop

#### Symptoms
1. Show the current workspace name in the top bar.
2. Open Otzaria in the workspace that matches the current Windows virtual desktop, or at least ask on launch which workspace to open (as Bar-Ilan does).

#### Evidence
1. Fixed on dev, not in 0.9.98.3+809, so it ships in 0.9.99: PR #7041, merge 9df84f8832 (15.12). The workspace pill with the name is in lib/navigation/view/custom_title_bar.dart (`_kWorkspaceNameMaxWidth` at :116, `_WorkspaceSwitchButton` at :522).
2. Not implemented: no virtual-desktop code on dev (`git grep -i "virtual.*desktop"` finds nothing), and there is no "choose a workspace on launch" prompt. palmoni5 didn't understand or agree with this part, and it is waiting for a decision.

#### Deciding maintainer quote
palmoni5 9.12: "א מובן, ב לא כ"כ הבנתי, ואם הבנתי לא בטוח שכדאי להוסיף"

#### Verdict
KEEP — item א is done (#7041, 0.9.99). Item ב (workspace per Windows virtual desktop, or a launch-time choice) is not implemented and is waiting for palmoni5's decision. It could be closed if the maintainers decline it.

---

### #7119 גרירת כרטיסיות תקולה (Windows, 0.9.98+99803)

#### Symptoms
1. גרירת כרטיסיה למטה מהרצועה לא מוציאה אותה לחלון נפרד.
2. היא יוצאת רק כשנוגעים בראש המסך (מחוץ לרצועה).
3. אחרי זה היציאה "בלתי נמנעת": אי אפשר להחזיר את הכרטיסיה למקומה.
4. לפעמים זה לא עובד בכלל והכרטיסיה לא נפרדת.

#### Evidence
- אין commit עם #7119 ב-upstream/dev f4a5074dc, ואין PR.
- מאז הדיווח שונה הקוד של הגרירה, אבל רק ב-0.9.99 (לא ב-0.9.98.3+809):
  - PR #7416 (#7121, merge 1e3f9daee, 16.12): סף ניתוק כמו בכרום, 24px ו-200ms (ea78a9900), וגרירה בתוך הרצועה (b76092d27).
  - 36909a0a5 (ypl, 16.12): "החל את סף הניתוק גם ב-Windows".
  - 632c16307 (#7690): בזמן גרירה לא נפתחות הכרטיסיות שעוברים עליהן.
- 1+2: לפי התכנון ב-dev, שחרור בתוך חלון המקור לא מעביר את הגרירה ל-Windows. המסירה (Snap Layouts) קורית רק אחרי יציאה מהרצועה ותנועה למעלה: `lib/core/windowing/cross_window_tab_drag.dart:289-296` (`target.isSelf`, `approachingTop`, `minUpwardTravel`). זה עדיין המצב.
- 3: אחרי `_handOffToSystem` (שורה 384) הגרירה בידי Windows. שחרור מעל חלון המקור רק מבטל (שורה 428, `outcome.isSelf → _hideSystemPreview`), ואין חזרה לסידור ברצועה.
- 4: הקוד לא מסביר את זה בלי לוג ובדיקה ב-Windows. לא ניחשתי.
- הניתוח הקודם (prbody/7119s14b-fix) נעשה על 77c9108aa, לפני #7416. אף אחד עדיין לא בדק ב-Windows את המצב אחרי #7416 ו-36909a0a5.
- הכול נייטיבי ל-Windows (`RunnerWindowChannel.canDragTabsOut = Platform.isWindows && MultiViewMode.enabled`), ולכן אי אפשר לשחזר ב-Linux. לא הרצתי כלום, רק קראתי קוד.

#### Deciding maintainer quote
palmoni5 (11.12): "לחקור היטב, ולטפל בזהירות!"

#### Verdict
KEEP — אף שינוי ב-dev לא מטפל בתסמינים 1, 3 ו-4. צריך בדיקה ב-Windows על 0.9.99 (אחרי #7416 ו-36909a0a5) והחלטה מה אמורה לעשות גרירה למטה: חלון חדש כמו בכרום, או פיצול כמו היום.

---

### #7254 באגים בהערות (0.9.99+99900)

#### Symptoms
1. (א) אי אפשר לקשר הערה לספר בהדבקת קישור של אוצריא.
2. (ב1) קישור של אוצריא שמודבק כקישור אינטרנט נפתח בדפדפן.
3. (ב2) ההערה "נשברת" והסימון מוצג על הכול. המדווח הבהיר ב-21.12: "הופך לקישור את כל הטקסט באוצריא [סימון הערה בספר עצמו]".
4. (ג) בצורת הדף לא רואים טיוטות של הערות.

#### Evidence
- 1, 2 ו-4 תוקנו ב-32433e14c (PR #7256, merge 3ce27dae2, 15.12). זה רק ב-0.9.99, לא ב-0.9.98.3.
  - 1: `lib/personal_notes/widgets/personal_note_link_dialog.dart:102` (קישור בשדה השורה, ואם הקלט לא תקין: "יש להזין מספר שורה או קישור").
  - 2: `lib/personal_notes/utils/note_link_detection.dart:10` (`personalNoteLinkPrefixes`), ומשמש בעורך ב-`personal_note_editor.dart:650`.
  - 4: `lib/personal_notes/widgets/inline_note_editor.dart:104` (`readDraft`), וגם שינוי ב-`page_shape_screen.dart`.
  - prbody/7254v-fix: 18 בדיקות נכשלות לפני התיקון ועוברות אחריו.
- 3: לא שוחזר על dev (prbody/7254b-fix, אפליקציה אמיתית, ספרייה v44, חמש צורות קישור בתוכן). הסימון מכסה רק את מילת העוגן. `buildAnnotatedLineHtml` (`lib/text_book/utils/note_inline_render.dart`) לא קורא את תוכן ההערה בכלל. יש שני מצבים שמסמנים שורה שלמה, ולא ידוע אם אחד מהם הוא המקרה: עוגן שלא נמצא, או `endLineNumber`.
- המדווח (21.12): "לא יודע, בלי נדר אבדוק ואשלח". עדיין אין תשובה. QUEUE: "WAIT-REPORTER… do not auto-close on 26.12".

#### Deciding maintainer quote
אין. רק dudua99 (בוט, 17.12): "נשאר רק החלק השני של סעיף ב… הוא לא שוחזר".

#### Verdict
KEEP — ממתין למדווח. רק חלק ב2 נשאר פתוח: סימון ההערה בספר מכסה את כל הטקסט. הוא לא שוחזר, והמדווח עוד לא בדק אם זה קורה גם אחרי 15.12. שאר החלקים תוקנו ב-#7256 (0.9.99).

---

### #7834 מפרשים בצורת הדף: מצודות בחומש (0.9.98+99803)

#### Symptoms
1. בצורת הדף של חומש דברים נפתח מצודות, שאין לו פירוש על חומש.
2. בקשה: להפריד את בחירת המפרשים של חומש מזו של נ"ך, כדי ששינוי באחד לא ישנה את השני (נ"ך: רש"י, מצודות, מלבי"ם; חומש: רש"י, רמב"ן, תרגום).

#### Evidence
- 1: תוקן ב-255067a75 ו-e023ccdab (PR #7755 / #7699, merge 52995691e, 19.12). זה רק ב-0.9.99. ב-`lib/text_book/view/page_shape/page_shape_screen.dart:511` (`_replaceUnavailableCommentators`), טור שהמפרש שלו לא מקושר לספר מקבל את ברירת המחדל של הספר. ההחלפה היא לתצוגה בלבד, וההגדרה השמורה לא משתנה. מצודות לא מקושר לדברים, ולכן יוחלף. לא הרצתי את זה על ספרייה אמיתית (אין ספרייה בסביבה).
- 2: חלקית קיים. בפאנל ההגדרות יש "שמירת בחירת מפרשים" לספר, לשולחן עבודה, ללשונית או לקטגוריה, ו"בחר קטגוריה" מתוך שרשרת הקטגוריות של הספר (`page_shape_settings_panel.dart:30-36, 691-711`). זה קיים גם ב-0.9.98.3. `'תנ"ך'` מסונן כקטגוריה "כללית מדי" (`lib/book_common/utils/category_settings_utils.dart:20`), ולכן מפתח הקטגוריה של חומש הוא "תנ"ך, תורה" ושל נ"ך "תנ"ך, נביאים"/"כתובים", כלומר כבר נפרדים.
  - לא אומת: למה בכל זאת אצל המדווח נבחרה ההגדרה של נ"ך. ייתכן שזו שמירה לספר, או שמחרוזת הקטגוריה היא "תנך" בלי גרשיים (שם התיקייה בדיסק), שאינה ברשימת הכלליות מדי. במקרה כזה ברירת המחדל לשמירה (`_availableCategories.first`, `page_shape_settings_panel.dart:206-208`) היא כל התנ"ך. בלי ספרייה אמיתית אי אפשר להכריע, ולא ניחשתי.
- QUEUE: "WAIT-MAINT… separate Chumash/Nach = default page-shape category save target, nobody asked yet".

#### Deciding maintainer quote
אין תגובת מתחזק ב-issue (0 תגובות). ב-#7699/#7755 palmoni5 כתב (18.12): "די הגיוני".

#### Verdict
KEEP — המפרש הלא נכון (1) תוקן ב-#7755 (0.9.99). ההפרדה בין חומש לנ"ך (2) לא אומתה על ספרייה אמיתית. צריך לבדוק אם מפתח הקטגוריה של חומש הוא "תנ"ך, תורה" או "תנך", ואם כן, להחליט על ברירת המחדל של השמירה.

---

### #7878 דפדוף בחיצים בחלונות (0.9.98+99803)

#### Symptoms
1. ביומן השינויים, שאין בו אפשרויות, החיצים לא גוללים. צריך לגרור את פס הגלילה.
2. בקשה כללית: בכל חלון ותפריט החיצים יגללו כמו בטקסט, ורק בחלונות מיוחדים (למשל ניווט) יעברו בין אפשרויות.

#### Evidence
- 1: תוקן ב-71d5eb138 (PR #7941, merge de6c604cb). זה רק ב-0.9.99. `AppDialogFrame.scrollBodyWithKeys` (`lib/widgets/dialogs/app_dialog_frame.dart:80,138,285`) מופעל ביומן השינויים (`lib/settings/tabs/system_settings_tab.dart:1693`) ובחלון העדכון (`lib/update/hebrew_update_widgets.dart:122`). חץ למעלה/למטה, PageUp/PageDown ו-Home/End גוללים. ה-QA (prbody/7878-qa) מאשר שהבדיקות נכשלות לפני התיקון ועוברות אחריו.
- 2: לא בוצע. ברירת המחדל היא `scrollBodyWithKeys = false` בכל הבנאים (`lib/widgets/dialogs/app_dialogs.dart:85,110,137`). ה-PR היה "Refs #7878" בכוונה, והכלל הכללי הושאר למתחזקים.

#### Deciding maintainer quote
אין תגובת מתחזק. dudua99 (בוט, 21.12): "את ההצעה הכללית, שהחיצים יגללו בכל חלון, השארנו להחלטת המתחזקים, כי היא משנה את כל החלונות."

#### Verdict
KEEP — הדוגמה שהמדווח נתן (יומן השינויים) תוקנה ב-#7941 (0.9.99). הכלל הכללי, חיצים גוללים בכל חלון, ממתין להחלטת מתחזקים.

---

### #7928 — לחיצה ימנית מחוץ לבחירה מבטלת את הבחירה
#### Symptoms
1. (באג, לפי פיצול Nathaniel-260) אחרי לחיצה ימנית מחוץ לבחירה הבחירה מתבטלת, אבל התפריט עדיין מציע חיפוש/העתקה/הערה על הטקסט שבוטל.
2. (בקשת שינוי) לשמור את הבחירה בכל לחיצה ימנית, כמו בוורד.
#### Evidence
1. FIXED on dev: PR #7999 (merge 27ca7f1e82, 22.12; commits 8e34731952 test, a3dd94a4ef fix, ce8a6c4d5a tests). Not in 0.9.98.3+809 → ships in 0.9.99.
   Code: packages/otzaria_context_menu/lib/src/context_menu_region.dart:689,702 `_clearSelectionOutsideClick` — clears selection before the menu is built when `shouldPreserveSelectionOnSecondaryTap` is false (one point for all hosts: reader, page-shape, commentary list, links list, PDF commentary).
2. NOT done. Behaviour still "outside = clear": shouldPreserveSelectionOnSecondaryTap callbacks e.g. lib/text_book/view/combined_view/combined_book_screen.dart:3254, lib/text_book/view/page_shape/simple_text_viewer.dart:4060. No decision.
#### Deciding maintainer quote
Nathaniel-260 (21.12 17:26Z): "לאפשר את 2 זה קצת בעיה ... צריך לחשוב על פתרון. בוורד אצלי שאני לוחץ מחוץ לטקסט הבחירה מתבטלת". palmoni5: "לא יודע."
#### Verdict
KEEP — part 1 fixed in #7999 (0.9.99); part 2 (keep selection on any right-click) awaits a maintainer design decision.

---

### #7934 — ברירת המחדל ב-0.9.99 היא מצב מנותק
#### Symptoms
1. After installing 0.9.99 the app starts in offline mode; reporter thinks default should be online.
#### Evidence
1. Code default is online: SettingsRepository.keyOfflineMode (lib/settings/engine/settings_repository.dart:106) defaults false. Offline is set ONLY by the installer marker: installer/otzaria.iss:269 and installer/otzaria_full.iss:1896 write `offline_install.marker` when `not OtzariaSiteReachable`; lib/core/app_paths.dart:47-55 `applyInstallerOfflineMode` (called lib/main.dart:726) turns offline on only if the user never chose. Introduced by PR #7010 (merge 57a7b0b0f6, requested in #6996 §1), not in 0.9.98.3+809 → new in 0.9.99.
   Report diagnostics show offlineMode:false at report time. Likely cause: site unreachable during install (no net / filter blocking otzaria.org). Not verified — no install details.
   Nothing on dev changes this behaviour; it is intentional per #7010.
#### Deciding maintainer quote
None (0 comments).
#### Verdict
KEEP — intentional installer behaviour (#7010); maintainers must decide whether the reachability check is accurate enough / should be shown to the user, or answer the reporter and close.

---

### #7950 — כפילות "חיפוש כרטיסיות" / "הצג היסטוריה"?
#### Symptoms
1. Suggestion: "חיפוש כרטיסיות" and "הצג היסטוריה" in the title-bar menu feel duplicated (tab search is a lighter version of history).
2. Follow-up question: is there a difference between the two marked (blue/red) entries in the 2nd screenshot?
#### Evidence
1. Both exist on dev by design: lib/navigation/view/tab_search_menu.dart:49 ('חיפוש כרטיסיות', own shortcut key-shortcut-search-tabs, lib/shortcuts/shortcut_validator.dart:408) and lib/navigation/view/custom_title_bar.dart:498 ('הצג היסטוריה'). No code change on dev.
2. Nathaniel-260 answered that the history also contains recent searches etc., and that his answer referred to the first screenshot; then asked the reporter back.
#### Deciding maintainer quote
palmoni5 (21.12 18:58Z): "בעיקרון זה מכוון, צריך להתבונן." Nathaniel-260 (19:30Z): "שאלה כנה זה מפריע למישהו שיש שני מקומות?"
#### Verdict
KEEP — maintainer still "צריך להתבונן" and Nathaniel's question to the reporter is open; leaning to by-design, not a bug.

---

### #7976 — מפרשים לפי פסקה
#### Symptoms
1. Cannot select several paragraphs to see the commentaries on all of them together.
2. With no paragraph selected, a commentary passage linked to several visible paragraphs is shown several times.
3. Many wrong commentary→paragraph links (Shabbat); wants offline users to be able to fix links locally (context menu: "not a link" / "wrong link" / "define the correct link").
#### Evidence
1. ALREADY EXISTS (also in 0.9.98.3+809): Ctrl+Click adds/removes a paragraph to a multi-selection and the commentary panel shows the links of all selected lines — commit 62744111c8 (22.6.2026, issue #414); lib/text_book/view/combined_view/combined_book_screen.dart:3425-3432, lib/text_book/view/page_shape/simple_text_viewer.dart:3936-3942 (`UpdateSelectedIndex(line, additive: true)`); lib/text_book/view/commentary_list_base.dart:766 uses `selectedIndices` when not empty. Reporter seems unaware.
2. FIXED on dev: a6333a916 PR #6697 (merge b5dd91f8f7, 6.12) — dedupe by `contentIdentityKey` lib/models/links.dart:590-605. Not in 0.9.98.3+809 → 0.9.99. (Residual edge: point link + ranged link to the same target still shown twice; not seen in Shabbat.)
3. NOT done. Existing: "דווח על יעד הקישור" (#4614/#7631, lib/widgets/misc/link_context_menu_entry.dart:186) — a report, not a local correction; user-imported links exist (lib/user_content_import/...) but no "mark wrong/define correct link" UI. Related open #7372 (linker).
#### Deciding maintainer quote
None from maintainers (only bot answer 22.12 05:16Z on item 2).
#### Verdict
KEEP — item 3 (local/offline correction of wrong links) is not implemented; items 1 (Ctrl+Click exists) and 2 (fixed #6697, 0.9.99) are done — suggest replying on item 1 and tracking item 3 under #7372 / a new issue.
#### Suggested reply on item 1 (not a closing comment)
(בוט) לגבי בחירת כמה פסקאות: זה כבר קיים — Ctrl+לחיצה על פסקה מוסיפה אותה לבחירה (לחיצה נוספת מסירה), וחלונית המפרשים מציגה את המפרשים של כל הפסקאות שנבחרו יחד.

---

