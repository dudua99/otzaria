claim: fix-pdfmem30
time: 2026-12-30T01:55:04Z
worker: 99-U7
what: pdfmem30 (notes/new29d.md section pdfmem30) - attribute native memory kept after PDF close
instructions: FIX.md + notes/new29d.md pdfmem30 + notes/round29.md perf29
wip: wip/fix-pdfmem30 85d5aa47e
done so far:
- engine probe (pdfium only, flutter test host): with dispose plateau +29MB, no leak; never-dispose control +1.5MB/doc. So app numbers are not pdfium docs left open.
next: Linux profile build + harness wip/fix-perf30-mem mem30_test.dart VARIANT=pdf under heaptrack; check PdfViewer page image cache / raster / GL (Xvfb llvmpipe) and closed tabs (_ClosedTabEntry keeps PdfViewerController)
heartbeat: 2026-12-30T02:04:54Z
heartbeat: 2026-12-30T02:07:28Z building linux profile with integration_test/mem30_test.dart VARIANT=pdf (cmd: flutter build linux --profile -t integration_test/mem30_test.dart --dart-define=MEM_OUT=/tmp/w/mem_pdf --dart-define=CYCLES=10 --dart-define=WAIT_MIN=0 --dart-define=VARIANT=pdf)
heartbeat: 2026-12-30T02:15:13Z reproduced (no heaptrack): VARIANT=pdf c1 RssAnon 992MB -> c10 1525MB (+59MB/cycle), Dart heap flat 176-193MB. Running heaptrack: heaptrack -o /tmp/w/ht/app build/linux/x64/profile/bundle/otzaria (bundle built with -t integration_test/mem30_test.dart VARIANT=pdf CYCLES=10)
heartbeat: 2026-12-30T02:56:09Z finding: growth = freed memory retained in glibc arenas (smaps anon@64M 121->447MB, [heap] 96->234MB; heaptrack live malloc flat 384-415MB; Dart _Image/_PdfDocumentPdfium counts flat). next: A/B with MALLOC_ARENA_MAX=2 and MALLOC_MMAP_THRESHOLD_=1048576 on the same binary
done: prbody/pdfmem30-fix 6ecaa06a7 (2026-12-30T03:10:25Z)
