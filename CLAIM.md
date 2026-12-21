claimed: 2026-12-21T11:33:54Z by worker 99-U1
what: fix-7872
instructions: FIX.md + notes/7872.md + notes/in/7872.md
wip: wip/fix-7872 (not yet)
next: read notes
progress 2026-12-21T11:37:03Z: wip/fix-7872 c155f0f572 — test 1 (fails on dev a1ec75174 line 356) + fix (browse list sorted by aramaicPlain, merged per key, 20 + 'הצג עוד (N)'). branch feat/aramaic-dictionary-browse-7872
next: measure first-frame/memory on real asset, related suites branch vs base, analyze/format/ui_lint, merge-tree, real shots
wip: wip/fix-7872-v2 c155f0f572 (wip/fix-7872 has an older amended test commit — ignore it)
progress 2026-12-21T11:53:01Z: suites test/tools branch 1929/0/~19; base run in progress. Real shots: worktree /root/shotwt (BEFORE upstream/dev), env /root/shots/env.sh, harness /root/shots/shots_7872_test.dart (copied into integration_test/), library = v44 seforim.db symlink in ~/.local/share/otzaria/books. flutter build linux --debug running (log /root/shots/build_before.log)
next: run shots before/after with shot_watch.sh, push qa-shots/7872-real, BODY/VERDICT
done: prbody/7872-fix c89666e88ec75ea40b4843a99a6cbb3f9be764d8 2026-12-21T12:15:25Z (READY; branch feat/aramaic-dictionary-browse-7872 c155f0f572; shots qa-shots/7872-real 40d3e0bbd7a27abfee8a6144498b4f194b0f10d6)
