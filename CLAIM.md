claim: 2026-12-22T09:27:57Z worker 99-U7
instructions: FIX.md + notes/4394n.md
wip: none yet
done so far:
- nothing
next: read notes/4394n.md, PR #7669 branch
2026-12-22T09:34:09Z heartbeat
done so far:
- current letter: FrankRuhlCLM bold, css 1.2em BUT wrapped by #7853 square-bracket span 11/12 -> effective 1.1 (27.5 at 25). Root cause of "not larger".
- glyph heights/em (fontTools): Frank .538, David .538, Keter .557, Ashkenaz .589, NotoSerif .647
- exactLineHeightStrut caps runs at 1.2 -> a bigger letter needs a targeted exception; LineMetrics.height lies with forced strut, use baseline spacing
next: test tur_seif_letter_size_test.dart (scale 1.3), fix: seif <b> opaque to square-bracket pass + kTurSeifLetterScale 1.3 + strut exception
2026-12-22T09:51:20Z heartbeat
wip: wip/fix-4394n 2842e61d7 (401ab4eee test, 13d09a184 fix, 2842e61d7 test update) on PR head 1e6481a85 - NOT yet pushed to feat/commentary-marker-spacing-4394f
done so far:
- real shots v44 qa-shots/4394n-real d21c42cdf (before 27.50, after 32.50, cand 30/32.5/35; spacing 38 everywhere)
- analyze/format/ui_lint clean, merge-tree clean
running: flutter test -j 1 test/widgets test/printing test/book_common test/text_book test/utils -> /tmp/s4394_branch.log and base (1e6481a85 + new test) /tmp/s4394_base.log
next: when suites pass: git push origin 2842e61d7:feat/commentary-marker-spacing-4394f (ff), prbody/4394n-fix (BODY full, REPLY, VERDICT), prbody/4394n-shots
heartbeat: 2026-12-22T09:53:42Z (loop)
heartbeat: 2026-12-22T10:08:45Z (loop)
heartbeat: 2026-12-22T10:23:48Z (loop)
done: prbody/4394n-fix 55ee13dd5dd87a7a5a3273a22ad0b0dfdd084dec (PR branch feat/commentary-marker-spacing-4394f ff 1e6481a85..2842e61d7, shots qa-shots/4394n-real d21c42cdf, prbody/4394n-shots 051973de4) 2026-12-22T10:28:12Z
