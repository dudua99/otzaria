claim: fix-btn-search
time: 2026-12-24T09:31:26Z
worker: 99-U10
what: btn-search perf (every button of the reader area)
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md section btn-search + prbody/btn-harness-fix
wip: wip/fix-btn-search (none yet)
next: read notes, set up env + harness
heartbeat: 2026-12-24T09:32:53Z
done so far:
- env setup running in background (setup_linux_probe_env.sh, flutter 3.50.1 to /opt/flutter, fetch_real_library.sh --with-index); base worktree = upstream/dev b872addec + uncommitted tool files from perf/action-probe-btn
- reading lib/search/bloc/search_bloc.dart (submit flow), view/full_text_facet_filtering.dart
next: build probe binary, run search actions normal; find candidates
