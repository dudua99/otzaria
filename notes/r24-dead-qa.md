# r24-dead qa — independent QA of `refactor/dead-code-r24-dead` @ 62dde94b0 (8 topics, −180 lines in lib/)

Read notes/round24.md and `git show origin/prbody/r24-dead-fix:VERDICT.md`. The coordinator already read every removed line, found 0 remaining uses in the branch and 0 new uses in the diffs of all 47 open PRs. What is left:
1. For each of the 8: is there a maintainer decision to keep it, an open issue that plans to use it again, or a use by name (plugins SDK, `docs/`, l10n)? `git log -S<name>` yourself; the "last caller removed in" column must be right.
2. Coverage: 21 tests were removed. For each group say what it protected; if it also protected a live path (for example the routing tests of getBookDataSource), check that the redirected test still fails when the live code is broken (one mutation per redirected group).
3. `flutter analyze` on the whole project (after a merge with the current upstream/dev), test directories of the changed tests, `dart format --set-exit-if-changed` on the changed files, ui_lint, tool/ci/test_timings.json is valid.

Do not add more removals. A needed fix → commit on the branch. Result prbody/r24-dead-qa with the final BODY.md.
