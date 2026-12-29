claim: fix-ref8486
worker: U10
start: 2026-12-29T22:35:55Z
instructions: FIX.md + notes/new29d.md section ref8486
heartbeat: 2026-12-29T22:39:09Z
findings: v44 Rashba parts 8623-8625 (א-ג, orderIndex 999) TOC level2 'סימן N'; parts ד-ז 'תשובה N'. Existing alias only one way: query סימן -> heading שאלה/תשובה (matchesOtherStructureWord, 6ca1ba7a6 #2707, 322577a5f #4893).
harness: fv_harness_test.dart from wip/fix-8437r-data (FV_DB/FV_Q/FV_OUT/FV_TOP/FV_RULES=1); library v44 at ~/lib44/seforim.db
next: reproduce on dev, then symmetric alias תשובה/שאלה -> סימן
heartbeat: 2026-12-29T22:42:16Z
wip: wip/fix-ref8486 c26e3c73a (test 991dbc0b1 + fix)
running: harness dev (../base8486) vs branch on /tmp/q8486.txt (1054 targeted) + q_all.txt (17648 from wip/fix-8437r-data)
heartbeat: 2026-12-29T22:59:25Z
wip: wip/fix-ref8486 9cc90511f (alias restricted to books under root category שו״ת + next number in heading; altToc unchanged)
done: dev vs first fix on 18,702 queries: 18,499 identical, 203 changed all with תשובה/שאלה
running: full rerun /tmp/qq_br3.tsv; next: compare, related tests branch vs base, final 2-commit branch fix/find-ref-responsa-unit-words-8486
heartbeat: 2026-12-29T23:10:07Z
final branch fix/find-ref-responsa-siman-8486 @ e059f3583 (2 commits, tree == wip 9cc90511f)
harness final: 18,702 q: 18,563 identical, 139 changed (all responsa words; 249 new rows all in שו״ת books)
running: related tests branch vs base (/tmp/T8486.txt)
done: prbody/ref8486-fix 78c3f90 READY fix/find-ref-responsa-siman-8486 @ e059f3583
