claim qa-split37
time: 2027-01-01T01:38:59Z
worker: 00-D
what: independent QA per QA.md of prbody/split37-fix (refactor/split37 @ dfedccc3c8)
instructions: QA.md + notes/dec31.md split31d/split32/split* rows + notes/round29.md
done so far:
- proof 1 (split_check upstream/dev HEAD): OK, MISSING 0, names 28->28; own byte check: moved blocks identical to dev lines 278-776 / 1289-1317 / 1348-1545 (only blank lines)
- merge-tree vs dev 23f98fdfd clean; PR heads >=8300 not in dev (88): no new conflict (8306 only, merged already)
next: full suite running since 01:51Z (logs /home/user/logs/{branch,base}.log, run.sh <dir> <log>); needs libgtk-3-dev + rust 1.99 (install once, not in parallel) + dart run tool/generate_search_index.dart + generate_settings_l10n.dart in both trees. at 18 min: same 9 failures both (root perms). proof 2 ref counts equal, raw_menu_rule ok.
heartbeat: 2027-01-01T01:43:59Z
heartbeat: 2027-01-01T01:59:02Z (loop)
heartbeat: 2027-01-01T02:14:04Z (loop)
heartbeat: 2027-01-01T02:29:07Z (loop)
heartbeat: 2027-01-01T02:44:09Z (loop)
heartbeat: 2027-01-01T02:59:11Z (loop)
heartbeat: 2027-01-01T03:14:13Z (loop)
