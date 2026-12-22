claim fix-7783b
time: 2026-12-22T11:57:08Z
worker: 99-U8
task: #7783 measure advanced search slowness (notes/7783b.md)
instructions: FIX.md + notes/7783b.md
wip: wip/fix-7783b (none yet)
next: read prior verdict, locate engine/app store code
done so far: v41 index downloaded to /tmp (schema 11, 8 segments, 7.93M docs); idx copy for 7.0.1 = meta without stored-only noteSpans + schema_version 10.
  bench: rust/examples/bench7783.rs (stream_with_counts via *_cb copy of the 3 stream fns), building e701 (v7.0.1) and e762 (v7.6.2)
next: run bench both versions; then synthetic personal books
heartbeat: 2026-12-22T12:02:06Z
done: base bench (5 reps) 6.0.0/7.0.1/7.6.2 on v41 index -> no engine regression, all kinds 30-1150 ms (4 cores)
running: add 3400 synthetic personal books (InIndex) to hardlinked copy idxp (add_personal7783 example)
heartbeat: 2026-12-22T12:17:05Z
done: prbody/7783b-fix 3972434 (NOT READY, engine cleared), wip/fix-7783b fe84fb4 2026-12-22T12:26:08Z
