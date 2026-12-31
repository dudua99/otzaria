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

progress 2026-12-31T22:55:49Z
wip: wip/fix-find8666 3f5ad82604ad923075dc1bcc25782fd8f2235831
done so far:
- fix narrowed: only a TOC entry whose whole location (after the title) is the alias' part (spelled out / initials without a numeral), not a part already in the title
- snapshot 18,355 queries v44 dev vs branch: 11 changed, all reviewed (8 Tur part queries, בית אהרן בבא קמא, ירושלמי סנהדרין פרק י, ירושלמי עירובין פרק ג); v45 q0: same 8
- merge-tree vs 73 open PRs: no new conflict; none touches find_ref_repository.dart
running: related tests (test/find_ref + importers) branch and dev: /root/w/rt.sh <tree> <out>
next: counts, ui_lint, build final branch fix/find-ref-part-only-8666 (test commit, fix commit), prbody/find8666-fix
heartbeat: 2026-12-31T22:58:48Z (loop)
done: prbody/find8666-fix 950d6949e (branch fix/find-ref-part-only-8666 @ 787fba879) 2026-12-31T23:03:15Z
