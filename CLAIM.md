claim: 2027-01-01T14:16:23Z worker 00-C
instructions: WORKER.md + FIX.md + notes/jan01.md sections speed79/speed80, speed43 rules, 11:10Z
will: speed of printing and PDF export of a long book; counting test first; branch perf/printexport-0101
next: read older TABLE.tsv of speed rows, find print/export code
heartbeat: 2027-01-01T14:21:50Z
base: pr-8678 head 0b92e019e (#8678 not merged; it already batches commentary content in printing_screen.dart)
done so far: read printing_screen.dart print path (_createBasePdf/_renderBlocksToPdf/_buildPrintBlocks/_writeOutputPdfToFile); ShapedText already caches its line break per width
next: benchmark MultiPage + ShapedText layout vs save on 2000 paragraphs (scratch test, not committed) to find where the time goes; needs libgtk-3-dev for flutter test native hooks
