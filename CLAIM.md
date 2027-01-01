claim qa-split37
time: 2027-01-01T01:38:59Z
worker: 00-D
what: independent QA per QA.md of prbody/split37-fix (refactor/split37 @ dfedccc3c8)
instructions: QA.md + notes/dec31.md split31d/split32/split* rows + notes/round29.md
done so far:
- proof 1 (split_check upstream/dev HEAD): OK, MISSING 0, names 28->28; own byte check: moved blocks identical to dev lines 278-776 / 1289-1317 / 1348-1545 (only blank lines)
- merge-tree vs dev 23f98fdfd clean; PR heads >=8300 not in dev (88): no new conflict (8306 only, merged already)
next: branch full suite near end (~41k tests, 27 failures = same as base so far, root perms). base run OOM-killed at +38904 ~452 -27 after 2485 files; rerunning the 634 missing files (logs/base_rest.txt, run2.sh, -j 1). Then compare totals + failure lists, write prbody/split37-qa.
heartbeat: 2027-01-01T01:43:59Z
heartbeat: 2027-01-01T01:59:02Z (loop)
heartbeat: 2027-01-01T02:14:04Z (loop)
heartbeat: 2027-01-01T02:29:07Z (loop)
heartbeat: 2027-01-01T02:44:09Z (loop)
heartbeat: 2027-01-01T02:59:11Z (loop)
heartbeat: 2027-01-01T03:14:13Z (loop)
heartbeat: 2027-01-01T03:29:16Z (loop)
heartbeat: 2027-01-01T03:44:18Z (loop)
heartbeat: 2027-01-01T03:59:20Z (loop)
heartbeat: 2027-01-01T04:14:22Z (loop)
done: prbody/split37-qa b66fec7 (READY; branch refactor/split37 @ dfedccc3c8, no QA commits) 2027-01-01T04:17:07Z
