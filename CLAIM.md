claim: firstrun0101 by worker 00-C at 2027-01-01T11:05:45Z
instructions: WORKER.md + FIX.md + notes/jan01.md section firstrun0101
plan: real Linux app (Xvfb) with an EMPTY data folder, upstream/dev; log every message/dialog/snackbar on start and in each screen/tool; table of at most 5 faults, failing tests on wip/firstrun-<n>. Not #8711 (noidx8711 is a separate row).
next: harness integration_test/firstrun_test.dart, move ~/.local/share/otzaria aside
2027-01-01T11:14:00Z wip: wip/fix-firstrun0101 e127051
done so far: real app on empty data (run1 log w/fr1_log.txt, dev 2504df15e). Seen: index-failed red text at start (= #8711, row noidx8711, not mine); tikkun_korim "שגיאה בטעינת התיקון: Exception: Book not found: בראשית"; shamor_zachor "שגיאה בטעינת הנתונים"; biographies fail = local build has no assets/bio (CI fetches it) -> not a fault; rail taps show no panel (checking)
next: run2 (nav state + typing in tools), then failing tests on wip/firstrun-<n>
done: prbody/firstrun0101-fix 09a2e47b9 (wip/firstrun-1..4) (2027-01-01T11:27:42Z)
