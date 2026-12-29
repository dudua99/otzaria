claim qa-taam8469
time: 2026-12-29T18:57:10Z
worker: 99-U9
instructions: QA.md + notes/new29d.md section taam8469 + prbody/taam8469-fix
what: independent QA of fix/search-taamim-font-8469 @ ee757ebba
wip: none yet (QA, no code fix); branch fix/search-taamim-font-8469 @ 029de642a (merged dev bcaafd11b)
done so far:
- fail-on-base: 5 new tests fail on dev bcaafd11b (4 snippet + 1 gematria) - verified
- own edge tests (ashurit, Mekorot, unscanned system font keep family; highlight keeps weight/size/color; null-family style untouched): pass
- cost 500 long snippets: dev 62-64ms vs branch 64-68ms (noise)
next: related suites branch vs base: flutter test -j 1 $(cat /tmp/testlist.txt) in /home/user/otzaria and /home/user/base
heartbeat: 2026-12-29T19:07:51Z
heartbeat: 2026-12-29T19:29:24Z suites running (~3400 tests done each side)
done: prbody/taam8469-qa 108f672 (wip/qa-taam8469 98fb4dcf4) 2026-12-29T19:38:08Z
