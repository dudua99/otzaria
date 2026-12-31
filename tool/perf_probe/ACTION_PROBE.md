# Action probe — what one user action costs in the real app (Linux)

One tool that measures any button: build a scenario once (profile mode), launch
it several times on the real library, get one TSV row per measured action.
Files: `run_action_probe.sh` (runner), `compare_action_probe.py` (summary /
before-after), `fetch_real_library.sh` (real data), `setup_linux_probe_env.sh`
(one-time machine setup), `integration_test/support/action_probe.dart` (the
engine), `integration_test/action_probe/*_test.dart` (scenarios). Nothing in
`lib/` is changed; the counters come from FrameTiming, the event loop, the
`FlutterTimeline` collector and `/proc`.

## Quick start (cloud container, Ubuntu 24.04, root)

```bash
tool/perf_probe/setup_linux_probe_env.sh          # once: packages, WPE SDK, Hebrew locale (~10 min)
python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64 --mode profile
tool/perf_probe/fetch_real_library.sh --with-index # once: library v44 + search index (~4 GB download)

tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/examples_test.dart \
  --cpu normal --data real --runs 5 --out /tmp/ap/normal.tsv
tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/examples_test.dart \
  --cpu weak --data real --runs 5 --out /tmp/ap/weak.tsv --no-build
python3 tool/perf_probe/compare_action_probe.py /tmp/ap/normal.tsv            # table
python3 tool/perf_probe/compare_action_probe.py /tmp/ap/before.tsv /tmp/ap/after.tsv
```

The first build takes ~15–25 min (Rust and C++ native parts); later builds of
another scenario or a changed `lib/` take 1–3 min. The runner skips the build
when the same scenario and the same source (HEAD + working-tree diff) are built
already; `--no-build` forces using the existing binary.

Options: `--runs N` launches (each a fresh process and a fresh data root),
`--warm K` warm repetitions after the cold one in every launch (default 3),
`--only 'name1,name2'`, `--count-builds` (one extra repetition per action that
counts rebuilt widgets; its times are not used), `--idle 60` (after the
actions: the app open on `ACTION_PROBE_IDLE_BOOK`, default בראשית, nothing
pressed, for 60 s), `--data synthetic` (the `PerfFixture` library: no download,
but the example scenario's real book titles do not exist there).

Disk: library DB 7.4 GB unpacked + index 2.8 GB (download cache deleted after a
verified unpack), build ~6 GB. RAM: the app takes 0.6–1.5 GB with the real
library; the weak profile limits it to 4 GB.

## Writing an action

```dart
void main() => runActionProbe([
  ProbeAction(
    'font bigger',                                   // the row name
    setup: (c) async => c.openBook('בראשית'),         // not measured
    act: (c) => c.tap(find.byTooltip('הגדלת גופן')),  // the event
    expect: (c) => find.text('...'),                   // the content the user waits for
    reset: (c) => c.closeAllTabs(),                    // not measured
  ),
]);
```

`ProbeContext` has `tap` (a mouse click), `rightClick`, `enterText` (focus +
one editing-value update, as the platform text input does, so `onChanged`
runs), `openBook(title)` (setup: adds the tab and goes to the reader),
`closeAllTabs`, `waitFor`, `settle`, `tabs` (the TabsBloc) and `tester`.
Waiting never asks for frames: every frame comes from the app itself.

How the app is driven: the scenario's `main` runs on the app's own
`WidgetsFlutterBinding` with a `LiveWidgetController` (the "framework" mode of
`framework_pdf_probe.dart`). The integration-test binding is NOT used: under it
the app drew ~10 empty frames per second while idle (only root layout/paint/
semantics, no widget rebuilt) and forced the semantics tree on, so nothing was
ever quiet and every number carried the harness's cost.

Tips for finders (learned on the 12 examples):
- Click the control itself. A navigation rail item is clickable only on its
  `IconButton`, not on its label: see `nav()` in `examples_test.dart`.
- Keyboard shortcuts are not available (`LiveWidgetController` key simulation
  fails with a null check in this mode); click the button a mouse user clicks.
- Tooltips carry the shortcut (`'חיפוש (CTRL + F)'`): match with a RegExp, and
  make the prefix unique (`'^חיפוש \('`, not `'^חיפוש'`, which also matches
  `'חיפוש כרטיסיות'`).
- A tab loads only when the reader shows it; dialogs open after a frame or two:
  wait for them in `setup` (`c.waitFor`).
- When an action fails, the log has `screen texts:` and `screen tooltips:`
  lines with what was on screen: fix the finder from them.

## What is measured (per sample)

| column | meaning |
|---|---|
| reaction_ms | event → raster end of the first frame that started building after the event |
| content_ms | event → raster end of the frame in which `expect` was first found |
| quiet_ms | event → start of the first 300 ms window with no frame, no scheduled frame and < 5% CPU (process tree); empty when not quiet within 15 s |
| ui_block_ms | longest stretch the UI isolate did not run (2 ms timer lateness) or the longest frame build, whichever is larger |
| frames, frames_over16, frames_over50 | frames from the event to quiet; over = total span (build start → raster end) |
| rebuilds | widgets built (only in the `builds` repetition of `--count-builds`: `debugProfileBuildsEnabled` + `FlutterTimeline.debugCollect`, works in profile) |
| cpu_ms | user+system CPU of the app and all its descendants, event → quiet (from /proc) |
| rss_mb | resident memory of the process tree at quiet (no forced GC in profile mode) |
| read_kb, write_kb, syscr, syscw | disk bytes and read/write syscalls of the process tree, event → quiet |
| lag_ms, lag_at_ms | the longest gap of the 2 ms timer alone, and when it ended (ms after the event; the window runs until quiet, so a gap after content_ms is not part of the action) |
| lag_run_ms, lag_wait_ms, lag_throttled_ms | inside that gap: CPU the UI thread itself used, time it waited runnable for a core (`/proc/thread-self/schedstat`), and time the process's cgroup was throttled by the CPU quota (`cpu.stat`). Gap − run − wait = the UI thread slept or was blocked |
| ui_cpu_ms | CPU time of the UI thread itself, event → quiet (on Linux the UI isolate runs on the GTK main thread, which also draws the window) |
| max_build_ms, max_raster_ms | longest frame build (UI thread: build + layout + paint) and longest raster of the frames of the window (FrameTiming) |
| stalls_over100 | number of timer gaps over 100 ms |
| calibration_ms | a fixed integer loop run in the app at launch, under the same CPU limit: divide by it to compare machines |
| phase | cold = first time the action runs in the process; warm = later repetitions |

Not measured yet: SQL statements and rows (the DB runs in worker isolates and
no counter exists without a change in `lib/`; read_kb/syscr show the I/O
instead), RSS after a forced GC (needs the VM service).

## CPU profiles

- `normal`: the machine as it is (this cloud container: 4 cores).
- `weak`: one core and 40% of it, 4 GB memory. The runner uses cgroup v1
  (`cpu.cfs_quota_us=40000/100000`, `cpuset.cpus=0`,
  `memory.limit_in_bytes=4G`), or cgroup v2 `cpu.max`, or as a last resort
  `taskset -c 0` + `cpulimit -l 40 -i` (no memory limit). What was used is
  written to `<out>.work/manifest.txt`.
  **There is no GPU here.** With cgroup v1 the runner therefore moves Flutter's
  raster thread and the llvmpipe workers (`LP_NUM_THREADS` = the other cores)
  to a cgroup without a quota on cores 1..n-1, as a stand-in for the GPU of a
  real weak PC; only the rest of the app (UI isolate on the GTK main thread,
  Dart workers, DB, search engine) is limited. Without it the software drawing
  used up the 40% quota and the main thread waited in FlView's draw for the
  raster thread's frame: 0.5-1.6 s "UI blocks" that were drawing only (btn-stall,
  24.12). `--raster-in-quota` restores the old setup for comparison.
  Even so a full frame of software drawing takes 100-300 ms; a gap with
  lag_throttled_ms = 0 and small lag_run_ms is the main thread waiting for it.
  On `weak`, judge the UI thread by max_build_ms, ui_cpu_ms and rebuilds.

The display is Xvfb 1280x800x24 + openbox, Hebrew locale (`LANG=he_IL.UTF-8`)
and the app language set to Hebrew. `RUST_BACKTRACE` is unset (the app crashes
with it, see notes/linuxshots/SHOTS.md).

## Data

The prebuilt index archive holds one top-level `index/` folder; that folder is
the index (`fetch_real_library.sh` unpacks it so). Without a valid index the
search dialog shows "אינדקס החיפוש לא קיים".

`--data real` (default) launches every run with a fresh data root
`<out>.work/run-N/home/.local/share/otzaria`: `books/seforim.db` and
`books/lexical.db` are symlinks to the verified cache, `index` links to the
prebuilt index, settings are seeded (offline, no updates, no auto indexing, no
tour/tips/ad, Hebrew, 1280x800). The library DB is opened by the app exactly
as an installed library (`readOnly: true`).
