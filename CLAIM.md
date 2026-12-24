claim: fix-size-vectors4
worker: 99-U8
time: 2026-12-24T15:01:19Z
what: size-vectors4 — fewer bytes per vector at SQ8-level accuracy vs f32 (notes/size-vectors4.md)
instructions: notes/size-vectors4.md + notes/round24.md
wip: wip/fix-size-vectors4 (none yet)
done so far: -
next: read prbody/size-vectors-fix; get v44 IVF + model; pick ~100-150 lists
heartbeat: 2026-12-24T15:09:32Z
done so far (15:15Z): v44 keyed base downloaded+sha ok (ceb76334), seforim-schema7.db v44 + model daas-p256-e4l8-v2 downloaded; build-plan @53fe822 running. Base: non-residual SQ8 minmax, 4096 lists 366..11963.
finding: fp32 ONNX embeds only ~10-16 windows/s on this 4-core container -> 300-400k windows (spec) = 6-10 h; will embed a smaller set of whole lists and leave a full-size command for the coordinator's PC.
