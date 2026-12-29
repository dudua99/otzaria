claim qa-8411c
UTC: 2026-12-29T12:05:08Z
worker: U10
what: independent QA of 8411b second round per notes/round29.md 8411c + QA.md
instructions: QA.md + notes/round29.md section 8411c
done so far:
- branch fix/find-ref-mishna-gemara-word-8411 @ 51c0c6984 fetched; harness = wip/fix-8411:wip-8411/fv_harness_test.dart (FV_DB/FV_Q/FV_OUT env)
- v44 DB: github.com/Otzaria/SeforimLibrary/releases/download/v44-20261218123905/seforim-schema7.db.zst.part-000/001 (cat | zstd -d)
next: none
heartbeat: 2026-12-29T12:07:17Z
heartbeat: 2026-12-29T12:12:22Z
findings:
- merge of branch with upstream/dev 26b643ca2 did NOT compile: respectHidden (#8364) lands in _findRefsExpanded; fixed in merge commit 371eee1dd
- regression: aliases "ש.ס. מכות", "ש.ס תמורה" etc (10 in v44) lose exact גליון/גליוני הש"ס result; _nameContainsWord compared raw alias word with normalized word. test+fix on wip/qa-8411c
heartbeat: 2026-12-29T12:51:52Z
heartbeat: 2026-12-29T13:07:13Z
done: prbody/8411c-qa fadc0a81da7a59ca3dacf10427de6fef7d508e55 (branch head e29e1b036) 2026-12-29T13:31:35Z
