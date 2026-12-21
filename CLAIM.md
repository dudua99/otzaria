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
