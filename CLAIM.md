claim: qa-laaz-empty
time: 2026-12-27T07:53:47Z
worker: 00-W4
plan: independent QA of wip/fix-laaz-empty @ 0b4177105 per QA.md + queue row (laaz-empty qa); clean branch fix/laaz-reference-links; output prbody/laaz-empty-qa
instructions: QA.md + queue row laaz-empty qa + prbody/laaz-empty-fix
heartbeat: 2026-12-27T08:03:47Z
done so far:
- env: flutter 3.50.1 at /home/user/flutter, v44 db (v44-20261218123905) decompressed; base = upstream/dev 5d32e38bf = wip parent (no rebase needed)
- v44 facts: laaz book 5813 outgoing REFERENCE 4781 (3788 to 'רש"י על X', 3552 distinct rashi lines, 74 rashi books). Scout's 1,620/12 books was partial (probe only iterated 12 titles)
- old test "ignores REFERENCE" came with e803ea91a (Nathaniel, 23.7) with no stated reason
next: build libzstandard_linux_plugin.so for flutter test probe; dump map; check 200 random lines text; run 16 laaz test files branch/base
