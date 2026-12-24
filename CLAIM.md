claim: fix-size-index
worker: 99-U1 (session 06:56Z)
started: 2026-12-24T07:52:15Z
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/size.md (section size-index)
wip: none yet
next: read notes
heartbeat 2026-12-24T07:52:30Z: reading notes/size.md + btn.md; checking disk/engine repos
heartbeat 2026-12-24T07:54:05Z: downloading v44 library to /tmp/w/v44 (github release parts), cargo build of SeforimSearchEngine@50fedd9 seforim-engine (no LTO, --no-default-features --features onnx) running; plan: build the new engine index on full v44 (otzaria/demo build), per-component size table. NOTE engine repo AGENTS.md/CONTRIBUTING: index format changes forbidden + engine/ edits only by pcinfogmach/KleiKodesh -> numbers + QUESTION only.
heartbeat 2026-12-24T07:59:25Z: RUNNING full v44 index build (SeforimSearchEngine@50fedd9, otzaria/demo build --keep-marks --text-parts) -> /tmp/w/newidx/marks-parts, log /tmp/w/build-marks-parts.log. Re-run: clone SSE, submodules, cargo build --release -p seforim-engine --no-default-features --features onnx, demo pubspec hooks user_defines source:file path:<so>, dart run bin/otzaria_demo.dart build --db seforim.db --index <dir> --keep-marks --text-parts. Old index (release otzaria-library-index.tar.zst v44) unpacked at /tmp/w/oldidx/index.
progress 2026-12-24T08:06:00Z: DONE build marks+parts (full v44, 8,068,680 lines): 1,805 MB on disk (1.83 GB tantivy + 64.9 MB FM sidecar), 1 segment, 5.9 min, peak RSS 1,006 MB. Breakdown: positions 825.9 MB, postings text 830.6, line_id term+postings 56.6, termdict text 34.2, fast 39.7, store 32.5, fieldnorm 8.1. Old (release v44 prebuilt, otzaria_search_engine 7.6.2): 2,554 MB, 8 segments; postings 974, positions 869, store 366, fast 270 (chunkKey+lineHash+lineCheck 157, used by its semantic code). Tool: /tmp/w/spaceuse (tantivy space_usage). RUNNING: plain + nopos variants. next: tables + QUESTION.md, prbody.
heartbeat: 2026-12-24T08:14:27Z (loop, index build running)
done: prbody/size-index-fix 38757ea (SCOUT DONE)
