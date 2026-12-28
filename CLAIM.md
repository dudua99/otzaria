claim: fix-8380 by worker 00-C (started 2026-12-28T08:30Z)
heartbeat: 2026-12-28T08:33:44Z
instructions: FIX.md + notes/new28.md section 8380 (scout)
wip: none yet (read-only scout so far)
done so far:
- code read on dev 68c5cad04: dialog (search_dialog.dart _performSemanticSearch / _buildSearchButton), SemanticModePanel status card, SemanticResultsBloc (_onSubmitted source==null -> unavailable notReady; _fetch failure -> failed+message; fallback -> semanticPartFailed / onlyLexical banner), results screen covers every status
- lexical.db is NOT used by smart search (only fuzzy/approximate mode)
- offline + no vectors -> phase needsDownload (status card + disabled button); download offline -> offline message (wording fixed by #8167, 2e63a54ad2, 27.12)
next: run semantic dialog/results tests + a scenario test (offline, no vectors, index building); then VERDICT (likely NOT READY: NEEDS REPORT)

done: prbody/8380-fix 94c6665 (2026-12-28T08:39:09Z)
