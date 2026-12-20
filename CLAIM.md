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
