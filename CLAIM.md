claim: fix-firstup0101
worker: 00-C
time: 2027-01-01T17:09:14Z
instructions: WORKER.md + FIX.md + notes/jan01.md section firstup0101
plan: data folder made by 0.9.98.3, then dev on it; check nothing lost, no false messages, errors.txt empty; old index.
wip: wip/fix-firstup0101 (not yet)
next: setup
2027-01-01T17:18:49Z progress:
done so far:
- env: Flutter 3.47.7 (tag) + 3.50.1 (dev), WPE old/new SDKs, library v41 (schema7 + old-engine index) in HOME=/work/home
- harness integration_test/firstup_test.dart (MODE=create on 0.9.98.3, MODE=check on dev), will be pushed to wip/fix-firstup0101
- finding: dev removed setting keys key-library-view-mode, key-library-show-preview (5acf9a271), key-restore-all-windows (98b43d0f7), key-talmud-bavli-open-format (d249af7b9), key-enable-html-links (46ad8e537) - deliberate
next: build 0.9.98.3 linux debug (running), run MODE=create, snapshot data, build dev, run MODE=check
2027-01-01T17:32:54Z heartbeat: MODE=create run on 0.9.98.3 (bash /work/run.sh old create), waiting for its own index run to finish; wip/fix-firstup0101 @ edfe4ce has the harness
2027-01-01T17:42:24Z progress: 0.9.98.3 data made and snapshot at /work/snap098 (container only; logs + file list on wip/fix-firstup0101 @ e81b776). next: dev linux build (running), then bash /work/run.sh new check on a fresh copy of the snapshot
2027-01-01T17:51:58Z progress: dev check on 0.9.98.3 data: settings/tabs/workspaces/bookmarks/history/notes/plugin all kept (log-check.txt on wip). old index removed at start, full reindex. next: check2 run (bash /work/run.sh new check2 on a fresh copy of the snapshot): search during and after reindex
2027-01-01T18:00:24Z heartbeat: check2 running (dev reindex of the whole v41 library after the old index was dropped). Finding so far: search during reindex shows 'לא נמצאו תוצאות'; banner to be verified in check3
2027-01-01T18:18:31Z heartbeat: check2 still reindexing (2.1G new index)
2027-01-01T18:26:46Z progress: fault 1 = errors.txt 'Processed: 0/0' after a full rebuild (failing test wip/firstup-1 @ 600d6665b). check3 showed my first 'no results' was the TOC filter, not the search (no fault). next: check4 = the real search panel during reindex
2027-01-01T18:30:36Z done: prbody/firstup0101-fix 1e73e33826a667fce973d5a37967f57c5d6fa9b8
