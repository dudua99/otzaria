claim: qa-8276
time: 2026-12-26T21:24:26Z
worker: 00-W1
what: independent QA of prbody/8276-fix (fix/plugin-openurl-8276 @ 15ea19a1f)
instructions: QA.md + notes/in/8276.md
done so far:
- claimed
next: read diff + issue, base test fail proof
heartbeat: 2026-12-26T21:29:02Z
wip: wip/qa-8276 ff56097bb9e72e8ed4f68703e5c2f413897bbba9
done so far:
- branch test fails on dev (2/2), passes on branch
- twins found: ui.showWarning, ui.pickFolder, fs.pickUserFile, reader.closeTab: QA test 5695fcdc5 + fix 262b653fa + format ff56097bb (on wip/qa-8276, not yet on fix branch)
running: flutter test -j 1 test/plugins/bridge + 3 docs tests, on qa and on ../base (upstream/dev + new test file)
next: compare counts, merge-tree, push to fix/plugin-openurl-8276, prbody/8276-qa
done: prbody/8276-qa 52388e18faec894d7021454a2ac8dad5591feb53 (fix/plugin-openurl-8276 @ ff56097bb) 2026-12-26T21:34:30Z
