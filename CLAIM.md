claim fix-find8666
UTC 2026-12-31T22:13:22Z
worker: 00-B
will: fix #8666 per FIX.md + notes/dec31.md section find8666

progress 2026-12-31T22:28:43Z
wip: wip/fix-find8666 46b7e4e886eac6f677678e53f55f6e17a3b9c4ac
instructions: FIX.md + notes/dec31.md section find8666
done so far:
- reproduced on dev 0cb9cc1b4 with v44 (release v44-20261218123905 seforim-schema7.db.zst parts) via harness fv_harness_test.dart of wip/fix-ref8486c-data: "טור יוד" -> row1 = book טור seg 0
- root: _planTocLookups skips hits with remainingTokens empty even when _acronymSectionTokens non-empty (alias "טור יו\"ד" eats whole query); _dbHitResults returns book only. Twin of 3aca6e3e3 (secondary path already does it)
- commits: test dac26deb1 (3 fail on dev, 5 pass on branch), fix 46b7e4e88
running: snapshot 18,355 queries (q0 + 16,304 multi-word aliases with a section tail + every 10th of both.txt) dev vs branch: /root/w/run.sh <tree> <out> FV_TOP=200
next: compare snapshots, related tests branch vs dev, analyze/format/ui_lint, merge-tree vs open PRs touching find_ref_repository.dart, result prbody/find8666-fix
heartbeat: 2026-12-31T22:43:45Z (loop)
