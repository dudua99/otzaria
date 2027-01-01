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
