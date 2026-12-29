claim fix-8411b by worker 99-U8 at 2026-12-29T11:08:36Z
will do: continue fix/find-ref-mishna-gemara-word-8411 @ 22ab8582a per prbody/8411-qa VERDICT + wip/qa-8411; add regression queries as tests
instructions: FIX.md + QUEUE row 8411b + prbody/8411-qa
wip: wip/fix-8411b 51c0c6984
done so far:
- 2026-12-29T11:37:54Z fix + tests committed (1e5144994 test, 51c0c6984 fix) on top of fix/find-ref-mishna-gemara-word-8411 @ 22ab8582a
- real-data check (QA harness fv_harness_test.dart, v44): QA set 15/99 changed vs 22ab858, all 14 alias queries now = dev, "שבת קיג ב משנה" -> none; author set 11/3842 changed (3 alias -> dev, 8 nonexistent mishna chapters -> none)
next: suites test/find_ref test/book_aliases test/utils branch vs dev, merge-tree vs dev, push fix branch, prbody/8411b-fix
done: prbody/8411b-fix a5b9ee2aa (branch fix/find-ref-mishna-gemara-word-8411 @ 51c0c6984) 2026-12-29T11:51:12Z
