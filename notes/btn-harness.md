# btn-harness — the action probe: one tool that measures any button (all btn-* units wait for it)

Read notes/btn.md first. This unit builds the measuring tool and proves it. It does not improve the app.

There is already a base: `tool/perf_probe/` (README.md, `run_perf_probe_posix.py`), `integration_test/support/perf_fixture.dart`, `perf_recorder.dart`, `perf_resource_workload.dart`, `perf_probe_wait.dart`. It measures PDF/reader workloads with a synthetic library. Reuse it, do not write a second framework. See also how notes/7883s.md and notes/8051r.md ran the real app on Linux.

## What is needed
Branch `perf/action-probe-btn` from the current upstream/dev, files only under `tool/` and `integration_test/` (nothing in lib/; if a counter in lib/ is unavoidable, use an existing hook such as `debugOnRebuildDirtyWidget`, the VM timeline or the sqlite trace).
```
tool/perf_probe/run_action_probe.sh --scenario <file.dart> --cpu weak|normal --data real|synthetic --runs 5 --out out.tsv
tool/perf_probe/compare_action_probe.py before.tsv after.tsv
```
- **Scenario file** = a short Dart list of steps: name, setup, the action (tap/right click/key/text by finder), and the finder of the expected content. Writing one more action must take a few lines.
- **Per action:** reaction ms (event → rasterFinish of the first frame that changed), content ms (event → rasterFinish of the first frame that contains the expected finder), quiet ms (event → no frames, no pending isolate/DB work, CPU < 5% for 300 ms), longest UI-thread block, frames over 16/50 ms, rebuilt widgets, DB statements (and rows), CPU ms of the whole process tree (utime+stime from /proc), RSS after GC. Median + min/max of the runs, cold (first time in the process) apart from warm.
- **weak:** one core and about 40% of it (cgroup `cpu.max` if allowed in the container, otherwise `taskset -c 0` + `cpulimit`), 4 GB memory limit if possible. Write in the README what was really used, and run a fixed CPU loop at the start of every run so that numbers from different cloud machines can be normalised.
- **profile build**, Hebrew UI, 1280x800, Xvfb. Build once, run many times (`--use-application-binary`).
- **real data:** library v44 (`seforim-schema7.db.zst`, SeforimLibrary release v44-20261218123905), opened exactly as the app opens an installed library (read-only), the lexical DB, and the prebuilt search index of the same release if the disk allows (`otzaria-library-index.tar.zst`, about 2 GB to download, 2.8 GB on disk). Check `df -h` first and write what fits. A script `tool/perf_probe/fetch_real_library.sh` that downloads, checks the SHA and caches.
- **idle measure:** `--idle 60` = the app is open on a book, nothing is pressed: CPU ms, wake-ups, frames, disk reads/writes, per thread. (btn-idle uses it.)

## Proof that the tool tells the truth
1. Two runs of the same build: no action differs by more than the reported noise. Report the noise per metric.
2. A deliberate 100 ms busy loop in one handler (never committed) shows up as +100 ms (more on weak) in that action only.
3. 12 scenario actions as an example, one from each: open a text book, switch tab, open the commentary panel, choose a commentator, font bigger, in-book search, find-ref typing, library category, search submit, settings open, calendar next month, open history. Publish their table for `weak` and `normal`: this table decides which area goes first.

## Result
`prbody/btn-harness-fix`: VERDICT.md (READY + branch + SHA + exact commands for the other units, disk/RAM needs, noise), the table of the 12 actions. Clear English in the README part for the workers; the PR text in Hebrew comes later. As soon as the tool works for real, push — improvements can follow in later commits; other units wait for you.
