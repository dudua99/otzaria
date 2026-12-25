# 00-W1 findings (25.12), open tikkun korim, normal, dev 5d1510840
- "RenderParagraph.getDryBaseline=2716" in the --count-builds list is NOT dry layout: Flutter 3.50.1 box.dart labels the
  real baseline cache (_CachedLayoutCalculation.baseline, used by getDistanceToActualBaseline) with the same
  '<type>.getDryBaseline' timeline name. A local stack print in RenderParagraph.computeDryBaseline never fired in the real app.
  So it is just the per-word baseline lookups of the baseline Rows (reader_row.dart:524, stam_word.dart:250). No dry-layout caller.
- Lines built at open: the reading column has 42 lines; each built exactly once (local debugPrint in reader_page itemBuilder:
  items 20..0 then 21..41). No duplicate builds.
- Timeline (count-builds + debugProfileLayoutsEnabled, inflated by profiling): LAYOUT 172 ms, BUILD 85 ms, PAINT 34, SEMANTICS 30;
  list items are built inside layout (RenderSuperSliverList 124 ms incl.). RenderParagraph layout 33 ms total.
- CPU samples (VM service getCpuSamples after setFlag profiler=true, 1 ms period, cpuprof.py): frame work ~81 samples per open;
  RenderObject.layout 84 incl, TextPainter.layout 54 (RenderParagraph 33 + tikkunWordWidth via computeTikkunGapAverages/fitTikkunLine ~11
  + measureStamWidthModel ~9 cold only), buildScope 41, flushSemantics 33, TikkunKorimRepository.torahPages Isolate.run spawn 7.
  _OneByteString.split / file reads in the samples = the probe's own _LagSampler/_CounterFile, not the app.
- cacheExtentScreens 1.5 (kReaderCacheExtentScreens) instead of the package default 2, measured in the real app (local edit): still
  all 42 lines built at open (0..41). The column is short; the cache is not the lever.
