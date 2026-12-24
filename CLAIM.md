claim btn-pdfui
time: 2026-12-24T22:36:37Z
worker: U1 (99-U1)
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md section btn-pdfui
wip: wip/btn-pdfui (none yet)
next: read section, FILES.tsv
progress 2026-12-24T22:37:47Z:
- reading lib/pdf_book (70 files, 22.6k lines) in 3 parts; test PDF for the probe: 150 pages Hebrew with outline, made with Chromium (/tmp, script in result)
next: scenario integration_test/action_probe/pdfui_test.dart opening a PdfBookTab from the file; measure toolbar actions; ledgers
progress 2026-12-24T22:46:10Z:
- wip/btn-pdfui cbbc5cc2e: 2 wins, each test+fix: (1) pdf_commentary_panel _onSelectionChanged setState → 7 panel rebuilds per drag → 0; (2) pdf_book_screen onTabChanged setState of a field build never reads → 2 screen rebuilds → 0
- merge-tree: no new conflict (8072 7528 3036 8046 clean; 6220 same 6 files as dev)
- running related tests (148 files) branch then base: /tmp/w/pdf-*.log; probe pdfui_test.dart on dev (zoom/next/search/view mode)
next: counts, prbody/btn-pdfui-fix with FILES/ACTIONS from 3 reading passes
done: prbody/btn-pdfui-fix 37f1a74f6 (READY), branch perf/pdf-panels-rebuild-btn-pdfui cbbc5cc2e 2026-12-24T23:26:33Z
