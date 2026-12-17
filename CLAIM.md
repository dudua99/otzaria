claim fix-7721b
2026-12-17T23:39:57Z worker 00-B: fix 7721b (round 2, option א) per FIX.md + notes/7721.md DECISION -> prbody/7721b-fix
instructions: FIX.md + notes/7721.md (DECISION) + prbody/7721-fix
wip: wip/fix-7721b (none yet)
next: read notes, reproduce on upstream/dev
2026-12-17T23:43:49Z progress
wip: wip/fix-7721b c1ab76bb1 (test f8e09b8bb fails on dev 2/4; fix in seforim_repository getTocEntriesForReference: variant retry via AltTocQueryWord only when no complete match)
next: suites test/find_ref test/migration test/book_aliases test/data_providers test/user_content_import branch vs base; analyze/format/ui_lint; merge-tree; BODY/VERDICT
2026-12-17T23:45:16Z progress: wip/fix-7721b 4659972d9 (fix + Expando token-set cache, 4/4 new tests pass; merge-tree clean vs dev 319b6c27a and 67 open PRs)
running: flutter test -j 1 test/find_ref test/migration test/book_aliases test/data_providers test/user_content_import (branch in /home/user/otzaria, base in ../base @319b6c27a) — rerun if lost
next: counts, ui_lint, final branch fix/toc-spelling-fallback-7721 (2 commits), BODY/VERDICT -> prbody/7721b-fix
2026-12-17T23:52:07Z done: prbody/7721b-fix 3e6ca5c788f29d8411f4893bdbddf78036d9bf07 (READY, fix/toc-spelling-fallback-7721 @ 1d3a386cc)
