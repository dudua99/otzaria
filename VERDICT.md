READY

audit22 — 21 open 0.9.99 issues checked against upstream/dev f4a5074dc (22.12.2026). Code on dev read (file:line, sha, PR); release check via `git merge-base --is-ancestor <sha> 0.9.98.3+809`. No flutter run (code/history evidence; earlier worker tests cited where used).

Summary: CLOSE-FIXED 3 (7907, 7923, 7984) · KEEP 18. Coordinator override: 7974 downgraded from CLOSE-ANSWERED to KEEP because palmoni5 floated a dedicated shortcut ("אנטר איננו נכון. אולי קיצור ייעודי, אם לא קיים") — that is an open maintainer question, not a rejection; a ready answer text is kept in BODY.md in case they decide no shortcut.

| issue | verdict |
|---|---|
| #7907 | CLOSE-FIXED — מה שהמדווח אישר שהוא רואה (שם המפרש חוזר בחלונית שבצד, ב-0.9.98.3) תוקן ב-dev (#5098, #6096) ויגיע ב-0.9.99. |
| #7923 | CLOSE-FIXED — שלושת החלקים תוקנו ב-#7954 (0.9.99): שורה אחת לכל ספר עם מספר הכותרות, הרשימה נשארת עד שסוגרים אותה, ושני המסלולים מציגים את אותו נוסח. |
| #7984 | CLOSE-FIXED — Ctrl+Shift+L opens navigation with focus in the heading search (PR #5125, ships in 0.9.99). |
| #7974 | KEEP — MAINTAINER DECISION: a dedicated 'edit search' shortcut (palmoni5's own idea) yes/no. Enter rejected; Tab,Tab,Enter on the query bar already works (search_results_layout.dart:431). If no shortcut → close with the text in BODY.md |
| #1478 | KEEP — the screen in the screenshot was simplified (c0a77401b4 in 0.9.98.3, collapsed-by-default 05120e3f59 in 0.9.99), but the reporter's actual ask (remove settings) is an open maintainer disagreement; needs Y-PLONI to confirm the new screen suffices (then close) or name settings to drop. |
| #2835 | KEEP — the request itself (an arrow or double click instead of a single click) is not on dev; PR #7307 is waiting for maintainer review. Only the short-drag part is fixed (5f8f92e5d0, 0.9.99). |
| #4278 | KEEP — the settings jitter and the PDF zoom jumps are unfixed and unreproduced (waiting for the reporter's version, input method and a recording). The maintainer-approved split into separate issues has not been done yet. Only item 3 is answered (intended behaviour). |
| #5538 | KEEP — umbrella still has open items: M01 measurements, Q02 physical QA, M02 search policy (useCompactText/maxResults undecided), and unchecked T01–T10 (only T03/T06/S02 app-side landed on dev, 0.9.99). |
| #6033 | KEEP — the behaviour is by design, but the maintainer tied the issue to draft PR #6368 (a "settings for all books" button), which is not merged and is waiting for a scope decision. |
| #6793 | KEEP — Y-PLONI added the offline "הידעת?" tip (b56d415b93, 0.9.99), which covers palmoni5's suggestion. Still open: Nathaniel-260's answer, and the requested settings text and install-time window. Likely closable once maintainers confirm the tip is enough. |
| #6826 | KEEP — waiting for the reporter (menase-laazor) to send a new in-app report. After that, the maintainer asked the reporter themselves to close it. |
| #6987 | KEEP — release checklist item; maintainer forbids closing before 0.9.99 is released, and final pin/outdated check is still due at release time. |
| #7033 | KEEP — item א is done (#7041, 0.9.99). Item ב (workspace per Windows virtual desktop, or a launch-time choice) is not implemented and is waiting for palmoni5's decision. It could be closed if the maintainers decline it. |
| #7119 | KEEP — אף שינוי ב-dev לא מטפל בתסמינים 1, 3 ו-4. צריך בדיקה ב-Windows על 0.9.99 (אחרי #7416 ו-36909a0a5) והחלטה מה אמורה לעשות גרירה למטה: חלון חדש כמו בכרום, או פיצול כמו היום. |
| #7254 | KEEP — ממתין למדווח. רק חלק ב2 נשאר פתוח: סימון ההערה בספר מכסה את כל הטקסט. הוא לא שוחזר, והמדווח עוד לא בדק אם זה קורה גם אחרי 15.12. שאר החלקים תוקנו ב-#7256 (0.9.99). |
| #7834 | KEEP — המפרש הלא נכון (1) תוקן ב-#7755 (0.9.99). ההפרדה בין חומש לנ"ך (2) לא אומתה על ספרייה אמיתית. צריך לבדוק אם מפתח הקטגוריה של חומש הוא "תנ"ך, תורה" או "תנך", ואם כן, להחליט על ברירת המחדל של השמירה. |
| #7878 | KEEP — הדוגמה שהמדווח נתן (יומן השינויים) תוקנה ב-#7941 (0.9.99). הכלל הכללי, חיצים גוללים בכל חלון, ממתין להחלטת מתחזקים. |
| #7928 | KEEP — part 1 fixed in #7999 (0.9.99); part 2 (keep selection on any right-click) awaits a maintainer design decision. |
| #7934 | KEEP — intentional installer behaviour (#7010); maintainers must decide whether the reachability check is accurate enough / should be shown to the user, or answer the reporter and close. |
| #7950 | KEEP — maintainer still "צריך להתבונן" and Nathaniel's question to the reporter is open; leaning to by-design, not a bug. |
| #7976 | KEEP — item 3 (local/offline correction of wrong links) is not implemented; items 1 (Ctrl+Click exists) and 2 (fixed #6697, 0.9.99) are done — suggest replying on item 1 and tracking item 3 under #7372 / a new issue. |

Near-closable (need only a maintainer word): #6793 (offline tip b56d415b93 covers palmoni5's suggestion), #7033 (item ב declined?), #7950 (by design?), #7934 (installer behaviour of #7010 intended?), #7976 (item 3 → track under #7372).
