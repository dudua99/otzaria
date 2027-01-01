# speed82 (worker 00-B, 01.01) — work in the background after start, nobody touches the app
Base upstream/dev b4e720777. Flutter 3.50.1, Linux profile, Xvfb 1400x900, Hebrew, library v44 (seforim.db sha256 71fa24b0…), no search index, key-auto-index-update=false (as idle32/speed45), 3 restored tabs (Genesis + 3 commentators current, PDF, calendar). App pinned to one core (taskset -c 3).
Env: WPE runtime 2.48.7 (sha aba3c899…) + lunar libicu72/libavif15/libdav1d6 + libjpeg-turbo 2.1.5 built (-DWITH_SIMD=OFF) into /opt/wpe-sdk/lib. (noble's libjpeg62 lacks jpeg_skip_scanlines — do not use it.)
build: measure/build.sh <worktree>; instrumented copy: measure/apply.sh <worktree> (Zone timer counters, never committed).
runs:
- measure/run82.sh <bundle> <out.json> s0:10,s10:10,s20:10,s30:30,s60:30,s90:30,s120:60,s180:60  (plain1 = dev, instr1 = counters)
- fine timeline: run82.sh ... t1:1,...,t15:1,rest:15 (fine1, fine2)
- Dart CPU profile of all isolates for the first 13 s: measure/run82prof.sh <bundle> <prefix> 13 (cpuprof compiled with `dart compile exe`, sets flag profiler=true over the VM service right after the URI appears; period 500us) -> prof2.prof.txt
Result: all work after start ends at ~8 s (one core saturated 0-8 s: UI 1.2 s, DartWorker 2.8 s, raster 2.9 s, io 0.4 s); 8-120 s: 0-20 ms per 30 s; 120 s: update widget frame (raster 350 ms, known); errors.txt empty in every run.
Found on the way (not in scope, before the first frame): NavigationBloc constructor calls tabsRepository.loadTabs() only for `.isNotEmpty` (navigation_bloc.dart:28), so every restored tab object is built twice at start (visible as "PdfBookTab created" twice in the log). Not measured; cheap objects (bloc is lazy).
