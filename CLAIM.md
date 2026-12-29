claimed: 2026-12-29T06:02:57Z by worker 00-C
will do: QA of prbody/8385q-fix per QA.md
instructions: QA.md + notes/new29.md section 8385q
done so far:
- branch fix/find-ref-rosh-daf-8379-q @ 181a98070; test a6faf039c fails on PR head lib (1/6) and file fails on dev (3/6); branch 6/6
- running own query set (scratchpad qa_q.txt, ~5000: random titles+daf, two-word/last-word+daf, acronyms+daf, commentator+tractate+daf/amud, siman books+daf) dev (../base) vs branch with fv_harness
next: classify changes, suites, merge-tree, prbody/8385q-qa
heartbeat: 2026-12-29T06:04:26Z
- own set 5,285 queries: 3,278 changed (all empty on dev); 3,261 = dev top1 without daf; wrong: rank6 fuzzy 7/9, rank5 1/1, rank1 ירושלמי x5 (known) + 'משנה על X עמוד' x4 + 'רא"ש חגיגה'
- author set 12,493: no rank 5/6 suggestions
- QA commits on fix/find-ref-rosh-daf-8379-q: test + fix (best < 5) pushed
next: re-run both sets on new head, suites, prbody/8385q-qa
heartbeat: 2026-12-29T06:17:43Z
- re-run: own set only the 10 rank 5/6 queries changed (8 wrong -> empty, 2 plausible -> empty); author set 0/12493 changed
- running suites: bash scratchpad/suite2.sh (test/find_ref + 19 importers; branch be66359e9 vs merge-base 68c5cad04 in ../old7)
next: counts, prbody/8385q-qa
heartbeat: 2026-12-29T06:30:21Z
done: prbody/8385q-qa 8ea1b7128 (READY; branch fix/find-ref-rosh-daf-8379-q @ be66359e92)
