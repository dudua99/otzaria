claim: 2027-01-01T16:52:55Z worker 00-F
will: pdfrx390 per notes/jan01.md section pdfrx390 (compare pin b6f5330 with pdfrx 3.9.0, then pubspec)
instructions: FIX.md + notes/jan01.md pdfrx390
2027-01-01T16:59:59Z progress:
wip: wip/fix-pdfrx390 10f539d6a
done so far:
- pin b6f53307 = one commit over 5ac52cd8 (in 3.9.0); identical hunks to 0cfe4095 (#939, merged 9d5dbaf8, in 3.9.0); test file byte-identical. No missing commit.
- Otzaria/pdfrx#26 (ours, #8332) is based on b6f53307 and does NOT cherry-pick on 3.9.0 (pdf_viewer.dart split into part files upstream).
- pubspec: override removed, pdfrx ^3.9.0, pdfrx_engine ^0.11.0; lock -> pdfrx 3.9.1 hosted, engine 0.11.1 (window_manager quoting kept). flutter analyze clean.
next: flutter test of pdf/printing tests on branch and on base b4e720777, then prbody/pdfrx390-fix
2027-01-01T17:08:06Z running: flutter test -j 1 on 227 pdf/printing tests (list: git grep -l 'package:pdfrx' test + test/pdf_book + test/printing) branch and base; merge-tree vs 64 open PRs: no new conflict
2027-01-01T17:13:18Z env: rustup toolchain 1.99.0 reinstalled + apt libgtk-3-dev needed for super_native_extensions native assets. running branch tests (base after)
2027-01-01T17:31:56Z heartbeat: tests running (branch + base)
2027-01-01T17:41:30Z heartbeat: branch 2 fails (pdf_reader_position 'קפיצה אחרי חישוב הפריסה', render_duplication_probe owner path) - both test assumptions vs pdfrx 3.8.2 #935 / file split; waiting base
2027-01-01T17:47:49Z heartbeat: branch full list +2757 -2; tests adapted a55ccaeae (both pass); waiting base run in /tmp/base
2027-01-01T18:03:22Z heartbeat: base +2759 -0; branch rerun running; BODY drafted
2027-01-01T18:13:08Z heartbeat: branch rerun at +1574 -0
done: prbody/pdfrx390-fix 420d7855f (READY, fix/pdfrx-390 @ a55ccaeae)
