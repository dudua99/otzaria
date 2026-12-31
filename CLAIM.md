claim: 2026-12-31T13:52:55Z worker 00-A
will do: split31c refactor per notes/dec31.md section split31c + notes/round29.md split29 rules, branch refactor/split31-c
instructions: WORKER.md + FIX.md + notes/dec31.md split31/split31c + notes/round29.md
wip: wip/fix-split31c (none yet)
next: read notes, set up flutter
progress 2026-12-31T14:00:05Z:
wip: wip/fix-split31c cec4c071c (3 commits on upstream/dev aa70ad07f)
done so far: files chosen = lib/search/seforim/seforim_backend.dart (1640->1252: book_catalog.dart real file + seforim_user_index_store.dart part) and lib/update/signature/openpgp.dart (1655->1512: openpgp_armor.dart real file, exported). No open PR (70 open, diffs vs merge-base) touches them. split_check OK (MISSING 0, ADDED code 0, names 78->78). analyze of folders clean.
env: flutter 3.50.1 at /root/sdk/flutter
next: ref counts, flutter analyze whole, ui_lint, related tests branch vs dev, full suite, Xvfb start, TABLE/BODY/VERDICT
heartbeat: 2026-12-31T14:19:52Z (loop)
progress 2026-12-31T14:23:02Z:
done so far: proofs 1-3 OK (split_check OK, ref counts equal, flutter analyze clean, format, ui_lint exit 0). related tests test/update test/search test/semantic_search test/indexing: branch = dev (3862 pass / 23 skip / 4 fail, same 4 root/permission failures). gpg matrix 69/69 both. merge-tree vs 70 open PRs: 0 new conflicts. Fork CI flutter_tests run 52980792641 on tmp/split31c-probe (dev baseline 52972018728 aa70ad07f all success); signing_guard dispatched.
running: Xvfb app start harness (/tmp/claude-0/sc/run_app.sh, local only), CI run.
next: check app log (0 FLUTTER ERROR, catalogue + operations), CI result, TABLE/BODY/VERDICT, final branch refactor/split31-c, prbody/split31c-fix
heartbeat: 2026-12-31T14:34:54Z (loop)
done: prbody/split31c-fix 8b8aee7 (READY, branch refactor/split31-c @ cec4c071c) 2026-12-31T14:49:00Z
