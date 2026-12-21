claim fix-4394l
worker: U10 run 2026-12-21T05:49:24Z
instructions: FIX.md + notes/4394l.md + prbody/4394k-qa
wip: wip/fix-4394l (none yet)
next: read notes, merge dev into feat/commentary-marker-spacing-4394f
heartbeat 2026-12-21T05:58:18Z
wip: wip/fix-4394l (merge of upstream/dev a1ec75174, clean)
done so far:
- merged dev, pushed wip; flutter 3.50.1 at /home/user/flutter; needs rustup 1.99.0 + libgtk-3-dev for tests
next: layout experiment — move the extra gap onto the breakable text space before the tag (letter-spacing), hidden part nbsp
heartbeat 2026-12-21T06:07:40Z
done so far:
- wip 3d83563d9: gap span (U+00A0, text size, transparent) after hidden סעיף; _RenderSelectionFillParagraph refits (lib/widgets/smart_text/tur_seif_gap_fit.dart) shrinking gaps whose letter starts a line
- finding: Skia justify gives all breakable spaces equal width; letterSpacing/en-space useless; static extra always lands on a margin
next: update tur_seif tests + add line-start layout test, full related suites
heartbeat 2026-12-21T06:20:24Z
wip: wip/fix-4394l cc5a75aab (NOTE: I pushed wip with -f once by mistake, wip only)
done so far:
- test 5a4cf9aa4 (fails before: 5 + compile), fix cc5a75aab; static approach: gap span only when visible text before the tag in the line
- finding: Skia never breaks between the word before the tag and tiny "[סעיף" -> tag never opens a wrapped line (scan 300-700px both paths)
next: related suites (test/widgets/smart_text test/printing test/book_common test/text_book), analyze, merge-tree vs #7905, BODY/REPLY
heartbeat 2026-12-21T06:34:08Z
done: suite test/widgets/smart_text test/printing test/book_common test/text_book = +5654 ~1 -0 on cc5a75aab; merge-tree clean vs dev a1ec75174 and #7905 e8bd257bb
next: real-app shots (Linux/Xvfb, v42 at /root/.local/share/otzaria) with /home/user/shots/shots_4394l_test.dart, before=400d1e63a after=cc5a75aab; then BODY/REPLY/VERDICT
heartbeat 2026-12-21T06:51:46Z
FINDING (real app, v42, Tur OC line 13, 1000px window): tag DOES open a wrapped line ("כלל [סעיף א]", "הממעיט [סעיף ד]"); static-only fix indented it 8.8px -> restored render-time shrink (tur_seif_gap_fit.dart + _RenderSelectionFillParagraph) -> 835.02/837 like round ו
wip: wip/fix-4394l-v2 (test 5270a8ffc + fix amended)
next: suite2 running (test/widgets test/printing test/book_common test/text_book), then shots before/after with /home/user/shots/run.sh, BODY
heartbeat 2026-12-21T07:19:08Z
pushed feat/commentary-marker-spacing-4394f 312d97d05..a2faca247 (merge 400d1e63a, test 5270a8ffc, fix a2faca247); shots qa-shots/4394l-real f46c30aec, report prbody/4394l-shots
next: suite4 (printing/book_common/text_book on a2faca247), then prbody/4394l-fix
done: prbody/4394l-fix d4b2dd1e6 (branch feat/commentary-marker-spacing-4394f @ a2faca247) 2026-12-21T07:30:28Z
