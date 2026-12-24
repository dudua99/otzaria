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
heartbeat: 2026-12-24T09:39:15Z
wip: wip/qa-size-unpack 41ef5fe0e (on top of perf/unpack-from-parts-size-unpack 7a1e23eed; not yet pushed to the branch)
done so far:
- updater suite: base 97a89be 1148 pass/18 skip/2 fail; branch 1157/18/2 (same 2, root user)
- own test: part deleted between download and extraction -> error, next try fetches only that part (pass)
- simplification: LibraryPartsExtractor named onProgress -> _extractZstParts removed; EtaPhaseKind.join removed (test moved to hash phase). bloc+eta+zstd_parts+space: 134/134
- measurement running: /root/mw/run.sh (warm, then DROP=1), logs /root/mw/warm.log drop.log
next: wide app suites branch vs base, finish measurement, write prbody/size-unpack-qa
heartbeat: 2026-12-24T10:04:21Z (loop: wide app suites running, logs /root/w/app-branch.log app-base.log)
done: prbody/size-unpack-qa 5a64f5b (READY; branch perf/unpack-from-parts-size-unpack @ 41ef5fe0e) 2026-12-24T10:05:19Z
