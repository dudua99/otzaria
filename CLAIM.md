claim: fix-8332
time: 2026-12-27T11:52:14Z
worker: 00-W2
what: FIX.md flow for #8332 (report-mistake selection adds first letter of next word, Rashba Bava Batra)
instructions: FIX.md + QUEUE row 8332
wip: wip/fix-8332 (none yet)
done so far: -
next: read issue, reproduce

heartbeat: 2026-12-27T12:05:05Z
done so far:
- v44 seforim.db obtained: github.com/Otzaria/SeforimLibrary/releases/latest/download/seforim-schema7.db.zst.part-000/001 (manifest seforim-schema7.db.zst.manifest.json, db_version 44). Rashba BB = book 2478 (Sefaria source).
- flutter 3.50.1 + apt libgtk-3-dev needed for native hooks.
- projectCorrectionSelection on every word of all 1363 lines: 0 wrong targets (not that layer).
next: reader selection layer (text_book_screen ~3409, liveRenderedLineSelection), editor highlight.

heartbeat: 2026-12-27T12:18:03Z
- widget probe (CombinedView, real lines 0-7, mouse drag per word, context menu report): selectedText exact for 12 words, renderedSelection null in test; no extra letter there.
- running: projection probe with removeNikud/removeTeamim/removePunctuation settings.
next: commentary-pane path (ContextMenuUtils._reportCommentaryError / restoreCommentarySelection), link-anchor ranges in combined view.

done: prbody/8332-fix 0d65d3d05 (NOT READY / NEEDS REPORT; not reproduced on dev e34af2750 with v44 text). wip: wip/fix-8332 5e24a1a
