claim: qa-eng6351 (worker 00-F)
time: 2026-12-31T08:16:01Z
instructions: QA.md + notes/dec31.md section eng6351 + prbody/eng6351-fix
branch: fix/multiword-alternative-6351 @ 37979f80e
next: setup qa worktree, fail-on-base, review diff, tests branch vs dev

progress 2026-12-31T08:23:49Z: wip/qa-eng6351 fe4b7b46b
found+fixed: (1) misplaced doc comment of _limitsDistance; (2) engine throws alternatives_as_phrases with partial word_match for ONE word (saved alternative auto-applied) -> search fails; fix in _multiWordAlternatives (wordMatch all). pushed to fix/multiword-alternative-6351.
next: related tests branch vs dev, merge-tree, BODY/VERDICT
heartbeat 2026-12-31T08:36:37Z: running /root/engtests.sh (187 files, eng then base)
heartbeat 2026-12-31T08:51:34Z: base suite running; branch done +2621 ~5 -2
done: prbody/eng6351-qa b2f6c65, branch fix/multiword-alternative-6351 @ fe4b7b46b (2026-12-31T08:52:07Z)
