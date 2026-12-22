claim: 2026-12-22T08:22:40Z worker U7
what: QA of prbody/6965k-fix (fix/plugin-blocked-website-6965k @ 6e5055671) per QA.md
instructions: QA.md + notes/6965k.md + prbody/6965k-fix + reviews on #7405/#7882/#7946
2026-12-22T08:23:39Z progress:
done so far: diff read (5 files lib/docs + 2 tests); pubspec diff vs dev empty; library 221e46ed2 read: Windows tracker isForMainFrame = Sec-Fetch-Dest/NavigationStarting/null, 204+CDP cancel marked by NavigationId; Linux native never calls shouldInterceptRequest (only custom schemes); Android uses request.isForMainFrame()
running: flutter test -j 1 test/plugins on branch (/home/user/otzaria, qa2) and dev 90016727e (/tmp/w/base2); logs /tmp/w/s6_branch.log /tmp/w/s6_base.log
next: fail-on-base of new tests, counts, analyze/format/ui_lint, merge-tree, prbody/6965k-qa
2026-12-22T08:40:38Z done: prbody/6965k-qa e7fe4a30777e467fe545d825841707b230d2c44f
