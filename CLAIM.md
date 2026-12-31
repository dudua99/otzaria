claim: 2026-12-31T23:13:45Z worker 00-A
item: func37 refactor (next long methods after func36)
instructions: notes/dec31.md sections split31d, split32, func32; FIX.md
wip: wip/fix-func37 (not yet)
done so far:
- claimed
next: read notes + func36 result/claim to know which methods func36 took
update: 2026-12-31T23:15:48Z
plan: branch refactor/func37 on upstream/dev 0cb9cc1b4. Methods (not widget trees, not in files of 73 open PRs, not in our READY/in-flight branches, not func32/35/36): (1) UpdatePackageManifest.fromJson 172 -> _parseEntry/_parseRemoval; (2) GematriaSearchScreenState._performSearch 165 -> _searchPaths/_withoutDuplicates/_screenResults; (3) DatabaseGenerator.createAndProcessBook 164 -> _updateExistingBook.
notes: mlen tool = func35/mlen.dart.txt (wip/fix-func35); flutter 3.50.1 at ~/flutter; apt libgtk-3-dev needed
next: extract (1), tests of the file before/after
heartbeat: 0.000000Theartbeat: 2026-12-31T23:25:01Z
wip: wip/fix-func37 cb3a70e2a
done so far: 54bed3828 UpdatePackageManifest.fromJson (update tests 127+1 = dev, needs apt zstd); 8dafca881 Gematria _performSearch (552 pass); 29d8a1830 format-only; cb3a70e2a createAndProcessBook -> _updateExistingBook
next: related tests branch vs dev (update+release+gematria+migration), split_check, analyze whole project, ui_lint, merge-tree vs 73 open PRs, TABLE/VERDICT
done: prbody/func37-fix b50b437fc (2026-12-31T23:35:04Z) READY refactor/func37 @ cb3a70e2a
