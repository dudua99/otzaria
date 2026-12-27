# 8332b probes (dev e34af2750, v44, real font FrankRuhlCLM via FontLoader)
- reader_realfont_probe_test.dart -> test/text_book/view/combined_view/, apply lib_print_probe.patch, needs /tmp/w8332/rashba.json (dump.py of wip/fix-8332).
- modes: --dart-define=mode=drag (default; release at 9 points: in last letter, edge, 1/4 1/2 3/4 of the space, first 0-3 px of next word) | dbl | dbldrag | shift; dpr 1.0/1.25/1.5.
- summ.py *.txt: cases/bad.
- probe_br.txt: --dart-define=br=true, lines 4/6/11 (have <br>), words on the visual line before each \n (where SelectionFillRichText applies its hard-break shift, dx~9.4 measured): 1458 cases, 0 bad.
- commentary_probe_test.dart: CommentaryListBase harness; mouse/stylus drag and direct SelectionEdgeUpdateEvent give EMPTY selection in this test scene (pen_selection_readers_test notes the same: drag in commentary body collapses in the test scene). Not usable yet.
