# audit31b — part b of the old-issues audit (57 issues)

Base: upstream/dev aa70ad07f (31.12 00:14Z). Data: search API (title, body, labels, milestone, comment count, who commented), prbody/* results, QUEUE.md, PR states in otzaria and the library/package repos, code on dev.

## FIX NOW
- **#8331** — READY+QA branch `fix/back-history-duplicates-8331` @ 784899f1b waited for PR #8307, which was closed unmerged. Rebased locally on dev aa70ad07f without conflict (same 2 commits, 4-line change in `_showHistory`), tests rerun (see VERDICT). Only the follow-up `fix/pdf-back-touch-targets-re8307` (Android check pending) still deletes `reader_back_button.dart`; prbody/8331-qa describes the 4-line filter it must take over in `reading_history_tooltip.dart`. Recommendation: open #8331's PR now (the old branch merges cleanly into dev, no push needed).
- **#8237** (0.9.99) — larger than 60 lines: queue section in the table (personal PDF books skip the PDF outline path at `find_ref_repository.dart:3913`).

## Closing list (FIXED)
- #8333 (PR #8349 merged), #8327 (PR #8344 merged; line_ref part waits for Nathaniel), #8181 (closed), #8330 (book text, not a bug), #8152 (English UI on dev; gaps = #8374).
- #8257 and #8179: fixed in Otzaria/flutter_inappwebview PR #92 (merged 29.12, 20d61f10), not yet in the app pin 7db7001e; Y-PLONI's open PR #8586 updates the package.

## Waiting on other repositories
- toldot-gedolei-yisrael#14 (#8355), positioned_sliver_list#13 (#8037), otzaria-plugins-store#9 (#8016), all OPEN.

## Rows the coordinator must read (maintainer comments, text not readable from the cloud)
#8327 (Nathaniel-260, line_ref question of 29.12), #8066 (Nathaniel-260 on our 23.12 proposal), #8137 (Y-PLONI, Nathaniel-260 on the poems layout).

TABLE.tsv: number, title, class, proof, next step. WAIT-MAINT rows have one Hebrew a/b question and our recommendation.
