claim: qa-split31d
worker: 00-E
time: 2026-12-31T14:47:53Z
what: independent QA of prbody/split31d-fix (refactor/split31-d @ f9768896c5) per QA.md + notes/round29.md split29 rules (proofs 1-4 on every ADDED line)
instructions: QA.md + notes/round29.md (split29 rules) + notes/dec31.md split31/split31d
wip: wip/qa-split31d (not yet)
next: set up flutter, split_check, ref counts, analyze, tests branch vs dev
heartbeat: 2026-12-31T14:53:41Z
done so far:
- split_check own run: names 7->7 gone=[], MISSING 2 = the two _logger lines (now ShamorZachorProgressProvider._logger), as the author says
- no moved method is used as a tear-off (add/removeListener stay in the class)
- flutter analyze (3.50.1) whole project: No issues; dart format 8 files 0 changed; ui_lint --check OK
next: reference counts of moved names dev vs branch, related tests branch vs dev, CI runs check, merge-tree vs open PRs + new dev
done: prbody/split31d-qa caa057c (2026-12-31T15:06:31Z)
