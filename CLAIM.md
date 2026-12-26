claim: qa-findref-verify
worker: 00-W1
what: independent QA of prbody/findref-verify-fix (fix/find-ref-false-hits-8181-8215 @ 391a179d6)
instructions: QA.md + notes/findref-verify.md
done so far:
- claimed
next: read note, diff, verify tests on dev
time: 2026-12-26T21:35:11Z
heartbeat: 2026-12-26T21:38:40Z
done so far:
- read diff: new skip in _planTocLookups only when initials consumed as title prefix and title lacks tractate name + initials; _tractateOfTitle only used for titles with 'על מסכת/משנה' marker (checked _isTractateInitials)
- v44 db from SeforimLibrary release v44-20261218123905 in /tmp/v44/seforim.db (not durable)
- own query set (751, gen script /tmp/myfv/gen.py, 22 overlap with author's) 
running: author's harness (wip/fix-findref-verify fv_harness_test.dart) FV_DB=/tmp/v44/seforim.db FV_Q=/tmp/myfv/queries.txt FV_TOP=200 on upstream/dev (../base) and on qa3=391a179d6
next: diff, classify every changed result
heartbeat: 2026-12-26T21:48:17Z
done so far:
- found regression of 391a179d6 vs dev: "מש טו/ז/כ" loses משנה שבת (book_acronym 'מש'), "סת טו/כ" loses אור הישר על סוטה (acronym 'סת')
- QA test 62? + fix on wip/qa-findref-verify (exempt hits whose own book_acronym is the initials); producer's 3929 set byte-identical to original branch; my 751 + 73 targeted: no same-tractate loss vs dev
running: flutter test -j 1 test/find_ref on qa3 and ../base (dev + test file)
next: counts, analyze, push to fix/find-ref-false-hits-8181-8215, prbody/findref-verify-qa
heartbeat: 2026-12-26T21:53:42Z (loop)
done: prbody/findref-verify-qa 00eafb934b1e264953f1a6a54c372c5d7e752ac2 (fix/find-ref-false-hits-8181-8215 @ 620bbd115) 2026-12-26T21:58:18Z
