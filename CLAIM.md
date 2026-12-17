2026-12-17T13:02:54Z worker 00-A: claim fix-7617
instructions: FIX.md + notes/7617.md
wip: wip/fix-7617 (none yet)
next: read notes, verify on current upstream/dev
2026-12-17T13:05:43Z progress:
done so far:
- v43 seforim.db: book 7502 "תלמוד עשר הספירות" has NO same-book rows in link (COMMENTARY 1631, LINKER 122, OTHER 28 — all to other books).
- The brown words "(לשאלה)" are Sefaria HTML anchors inside line_content: <a data-ref="Talmud Eser HaSefirot, Section I, List of Questions on Terminology 1" href="/Talmud_Eser_HaSefirot,_Section_I,_...">; 6252 such hrefs in this book (e.g. line 616).
- App: inline_html_document.dart colors every <a href> primary+underline; HtmlLinkHandler.handleLink returns false for a relative "/..." href → click is a no-op. isPreviewHoverableUrl false for it.
next: library-wide scan of relative hrefs (/root/scripts/scan.py, ~10 min); decide app vs LIBRARY; check git history of Sefaria anchor handling.
2026-12-17T13:08:21Z done: prbody/7617-fix 74b29cd9a (NOT READY LIBRARY: Sefaria <a data-ref href="/…"> anchors copied verbatim; 6,403 in 5 books)
