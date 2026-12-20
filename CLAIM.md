claim: qa-7831
claimed: 2026-12-20T12:26:26Z by worker 99-U1
will do: independent QA per QA.md of prbody/7831-fix
instructions: QA.md + notes/7831-input.md + QUEUE line
wip: none yet
next: read QA.md, prbody/7831-fix, verify root cause
heartbeat: 2026-12-20T12:33:09Z
done so far:
- producer test: base 1 pass/2 fail, branch 3/3
- independent chain v40(full)+p40-41(=v41 full)+p41-42(tag v42-20261206004418)+p42-43(=p41-43)+p43-44 (=v40+p40-44): renames per delta 0/5/52/134 = 191 old titles/188 books; table: 0 missing, 0 wrong target, no old title = current title, no source change. Pre-existing dev entry 8013 (deleted v41->v42) points to a gone book (harmless, not in this PR).
- e2e real SQLite (v41 DB + 2463/7808 retitled like the v44 delta) + buildLibraryCatalog: base 0 lines, tab keeps old title; branch tab gets new title, 660/19170 lines
next: related suites branch vs base, analyze/format/ui_lint, merge-tree, write prbody/7831-qa
done: prbody/7831-qa 7d4a15f (2026-12-20T12:41:49Z)
