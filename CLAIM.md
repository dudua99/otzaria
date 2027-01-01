claim: 2027-01-01T00:47:08Z by worker 00-E
unit: func38 refactor (next long methods after func37, same rules)
instructions: WORKER.md + FIX.md + notes/dec31.md sections split31d, split32, func32, "split* rows" + notes/round29.md split29 rules
wip: wip/fix-func38 (not yet)
done so far: -
next: read prbody/func32..func37 TABLE/VERDICT, list next longest methods untouched by open PRs
update: 2027-01-01T00:52:53Z
plan: branch refactor/func38 on upstream/dev ca66bd5a2. Methods (not widget trees, not in files of 77 open PRs nor our refactor/perf branches, not func32-37 tables, not speed43-45 domains): (1) PluginInstallerService._finalizeInstall 137; (2) crossCheckLegacyManifest 128 (release_data.dart); (3) TikkunVectorPdfWriter._writePage 143.
notes: flutter 3.50.1 at /root/flutter; mlen tool = wip/fix-func35 func35/mlen.dart.txt (run as standalone pkg with analyzer ^14.7.0); apt libgtk-3-dev zstd
next: extract (1)
heartbeat: 2027-01-01T00:55:43Z
wip: wip/fix-func38 79feedc9ab
done so far: d7694eb34 _finalizeInstall; f24b79b19 crossCheckLegacyManifest; 79feedc9ab _writePage (all analyze clean)
next: related tests branch vs dev worktree /root/base (test/plugins, test/update, test/tools/tikkun_korim, test/settings/services/backup_service_test.dart), split_check, analyze whole, ui_lint, merge-tree, TABLE/VERDICT
heartbeat: 2027-01-01T01:03:31Z
branch: refactor/func38 @ b96408d2b1 (same tree as wip 79feedc9a, commit messages corrected to real line counts 78/58)
done so far: analyze whole project clean; format clean; ui_lint 0 new; merge-tree 0 new conflicts vs 77 open PRs; split_check MISSING 3 (explained); tikkun PDF characterization: content streams identical dev vs branch
running: related tests (list in /tmp/w/L.txt = test/update test/tools/tikkun_korim test/plugins/services + 13 importers) branch and dev /root/base, -j 2
next: compare counts, TABLE/BODY/VERDICT, push refactor/func38 + prbody/func38-fix
done: prbody/func38-fix 2b75fc5455 (2027-01-01T01:10:27Z) READY refactor/func38 @ b96408d2b
