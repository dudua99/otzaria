claim: 2027-01-01T14:16:23Z worker 00-C
instructions: WORKER.md + FIX.md + notes/jan01.md sections speed79/speed80, speed43 rules, 11:10Z
will: speed of printing and PDF export of a long book; counting test first; branch perf/printexport-0101
next: read older TABLE.tsv of speed rows, find print/export code
heartbeat: 2027-01-01T14:21:50Z
base: pr-8678 head 0b92e019e (#8678 not merged; it already batches commentary content in printing_screen.dart)
done so far: read printing_screen.dart print path (_createBasePdf/_renderBlocksToPdf/_buildPrintBlocks/_writeOutputPdfToFile); ShapedText already caches its line break per width
next: benchmark MultiPage + ShapedText layout vs save on 2000 paragraphs (scratch test, not committed) to find where the time goes; needs libgtk-3-dev for flutter test native hooks
heartbeat: 2027-01-01T14:38:08Z
wip: wip/fix-speed80 e240ee9c2
done so far: profile (dart run + vm_service cpu samples) of MultiPage+ShapedText: 31% in _RegExp under ShapedTextLayout._shapeParts (_ltrPart on every Hebrew word). commit 1 = count test (debugLtrPartScans 40 -> 0), commit 2 = guard. AOT bench N=3000 paragraphs: total 995 -> 704 ms median, addPage 557 -> 261.
next: re-profile for a second hotspot; related tests branch vs base; analyze/format/ui_lint; merge-tree with open PRs; prbody/speed80-fix with TABLE.tsv
done: prbody/speed80-fix 80fdcc326 (branch perf/printexport-0101 @ e240ee9c2) 2027-01-01T14:51:34Z
