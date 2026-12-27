# 8332 probes (dev e34af2750, library v44)
- dump.py <bookId> <out.tsv>: decodes line_content (zstd dict) from seforim.db v44. Rashba BB = 2478.
- projection_probe_test.dart: projectCorrectionSelection on every word of all 1363 lines, 5 RenderSettings.
- combined_drag_probe_test.dart + lib_print_probe.patch: CombinedView with real lines 0-7, mouse drag over each word, context menu "דווח על טעות בספר"; the patch prints selectedText / live rendered selection / correction target.
Both expect /tmp/w8332/rashba.json (list of raw lines, from dump.py).
