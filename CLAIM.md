claim qa-7827
claimed: 2026-12-20T13:17:06Z by worker 99-U1
instructions: QA.md + prbody/7827-fix + QUEUE line 7827 qa
will: independent QA of fix/companion-initial-align-7827 @ 4e2eed485
next: set up branch, run tests, real-DB check
heartbeat: 2026-12-20T13:25:17Z
wip: none (QA, no code changes yet)
done so far:
- Flutter 3.50.1, v41 DB (SeforimLibrary release seforim-schema7 parts) at /tmp/w/db/seforim.db
- new tests fail on dev ba5afee60 (0 / 30 instead of 70), unit file does not compile on dev
running: flutter test -j 1 test/text_book/companion test/tabs test/text_book/view/text_book_screen_actions_test.dart test/text_book/view/text_book_screen_alt_titles_restore_test.dart test/text_book/view/text_book_screen_user_book_reload_test.dart on branch and base
next: compare counts, real-DB census of 697 simanim + other pairs, analyze/format/ui_lint, merge-tree
heartbeat: 2026-12-20T13:39:16Z
done so far:
- suites before my change: branch 1140 pass/1 skip, base 1134/1, 0 fail
- real-DB census (test kept only in scratch) all link-synced pairs: branch had 0 wrong but 118 seif sub-headings regressed ok->none (BH->MB 15, CD 87+16)
- pushed QA commit 2c7148be6 on fix/companion-initial-align-7827: sub-heading falls back within its parent; census now 0 wrong, 0 regressions
running: suites again on 2c7148be6
next: counts, ReadingScreen real-DB check optional, merge-tree vs dev + open PRs, write prbody/7827-qa
done: prbody/7827-qa 6485136 (2026-12-20T13:45:13Z); branch fix/companion-initial-align-7827 @ 2c7148be6
