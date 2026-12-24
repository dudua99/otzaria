claim: qa-size-unpack
time: 2026-12-24T09:27:03Z
worker: 99-U9
instructions: WORKER.md + QA.md + notes/size-unpack-qa.md + notes/size-unpack.md
wip: none yet
next: read notes, set up flutter, check out perf/unpack-from-parts-size-unpack
heartbeat: 2026-12-24T09:31:01Z
done so far:
- read notes/size-unpack-qa.md, app diff, updater patch; item 1: only the main DB asset ever gets split (catalog/lexical/talmud have no split) -> parts branch only for it; item 2: EtaPhaseKind.join unused in lib after the change (only test) -> remove
- env: flutter 3.50.1 at /root/flutter; updater clone /root/w/upd branch split-parts (patch applied via git am on 97a89be); app pubspec_overrides.yaml path override (uncommitted); v44 parts downloading to /root/v44
next: updater suite base/branch, app suites base/branch, own tests (part missing before extraction), measure
