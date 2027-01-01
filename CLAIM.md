claim: 2027-01-01T00:40Z worker 00-D
item: speed44 perf (tools: gematria, dictionary, measures, acronyms)
instructions: WORKER.md + FIX.md + notes/jan01.md speed43/44/45 + notes/round29.md perf29 rules
wip: wip/fix-speed44 716b7c247 (branch perf/tools-0101 from upstream/dev ca66bd5a2)
done so far:
- env: flutter 3.50.1 in /root/flutter; apt libgtk-3-dev pkg-config clang cmake ninja-build needed for flutter test
- probe (debugOnRebuildDirtyWidget): gematria 212 el/letter, acronyms ~820 el/letter, measures ~1260 el/digit
- win 1 measures typing: 39fce5ae5 test (fails on dev: 120 chips, 5049 el) + b7bddae33 fix (0 chips, 621 el); measurement tests 19/19 pass
- win 2 gematria typing: 4e4a428bb test + 55685ba6b fix (1484->516 el, 0 result cards)
- win 3 aramaic hebrew plain once per load: 27ce14510 test+hook + 716b7c247 fix (11363->7 parses on 2nd open)
- conflicts: measures fix conflicts with open #8623 #8672 (yom-chadash) -> left out, kept on perf/tools-0101-measures; aramaic hook moved to repository class to avoid conflict with our #8510
- FINAL branch perf/tools-0101 @ 7b06b460a (4 commits: gematria test+fix, aramaic test+fix), no new conflict with 77 open PRs
- related tests (58 files): branch-with-measures 1206 pass 6 skip; base + final running (/root/rel_*.log)
next: BODY/VERDICT/TABLE -> prbody/speed44-fix
old: gematria typing (setState of whole screen for live value), measures unit change, acronyms/aramaic typing; then related tests branch vs base, analyze, ui_lint, BODY/VERDICT/TABLE

done: prbody/speed44-fix 5d427b0e7 (final branch perf/tools-0101 @ 7b06b460a; side branch perf/tools-0101-measures waits for #8623/#8672) 2027-01-01T01:25:41Z
