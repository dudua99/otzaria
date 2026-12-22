claim qa-4394n
worker: 99-U1
started: 2026-12-22T10:29:09Z
instructions: QA.md (step 2a backlog) + prbody/4394n-fix + notes/4394n.md
wip: none yet
next: setup flutter 3.50.1, QA feat/commentary-marker-spacing-4394f 1e6481a85..2842e61d7
heartbeat: 2026-12-22T10:33:25Z
done so far: flutter 3.50.1 ready; diff 1e6481a85..2842e61d7 read
next: fail-on-base of tur_seif_letter_size_test, suites -j 1 base vs branch
heartbeat: 2026-12-22T10:44:45Z
wip: wip/qa-4394n-2 4dffc26bd (wip/qa-4394n is an abandoned draft)
done so far:
- fail-on-base 1e6481a85: 6/12 fail (size), confirmed; each lib part pinned (revert exact_line_height or text_manipulation -> 6 fail)
- BUG: line spacing 1.2 (setting 1.0-3.0, step 0.1): maxSeifFontSize=min(1.3,lh) drops the strut -> lines with a letter taller (regression vs 1e6481a85); 1.0/1.1 pre-existing. Fix: seif max independent of lh. test cace04839 (12 fail on 2842e61d7), fix 4dffc26bd (24/24)
running: suites -j 1 test/widgets test/printing test/book_common test/text_book test/utils on head and on /home/user/base (2842e61d7 + new test) logs /tmp/s_head.log /tmp/s_base.log
next: suites compare, merge-tree vs dev + open PRs, push ff to feat/commentary-marker-spacing-4394f, prbody/4394n-qa (BODY update from prbody/4394n-fix)
heartbeat: 2026-12-22T10:48:28Z (loop)
heartbeat: 2026-12-22T11:03:31Z (loop)
heartbeat: 2026-12-22T11:18:33Z (loop)
heartbeat: 2026-12-22T11:33:36Z (loop)
done: prbody/4394n-qa 178132ee3 (PR branch feat/commentary-marker-spacing-4394f ff 2842e61d7..4dffc26bd) 2026-12-22T11:35:53Z
