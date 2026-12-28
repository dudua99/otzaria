claim: fix-load-panels 2026-12-28T15:57Z worker 00-W2
instructions: WORKER.md + FIX.md + notes/new28.md (After the merge of #8306 + load-panels) + notes/load27.md + notes/btn.md §7-12
base: upstream/dev 6e2933a3e
wip: wip/fix-load-panels (not yet)
done so far:
- setup started: tool/perf_probe/setup_linux_probe_env.sh, fetch_real_library.sh (DB only; new engine index not prebuilt), flutter 3.50.1 in /opt/flutter
- reading code: side_panel_host.dart (child disposed after close via ContextOverlayPanel timer: no STAYS ALIVE there), library_panel.dart
next: count builds / statements per panel action (widget test on real v44 + probe), compare to old screens dev 68c5cad04
