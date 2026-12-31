claim fix-dead32
start: 2026-12-31T15:20:14Z
worker: 00-D
instructions: notes/dec31.md sections dead32 + dead31, FIX.md, notes/round29.md; read prbody/dead31-fix TABLE.tsv first
wip: wip/fix-dead32 (not yet)
next: read dead31 result, scan for duplicate helpers / constant params / unreachable branches / write-only private fields
progress 2026-12-31T15:23:23Z:
wip: wip/fix-dead32 36760fc90 (branch refactor/dead-3112b on upstream/dev df9820af5)
done so far:
- 10ac9c193 + a2b1271fb: _windowsLogPath (error_log_file) and _windowsPath (zip_entry_io) = windowsPublicationPath (file_publication_rename, MAX_PATH 260 == literal 260)
- third commit: isOfficialSeforimBook once (shamor_zachor_data_provider top-level), removed from reader mixin + dialog
- duplicate finder /tmp/d32/dups.py (body hash); open-PR file list excluded
next: more candidates (constant params, unreachable), then flutter analyze whole, related tests branch vs dev, TABLE.tsv
progress 2026-12-31T15:28:41Z:
wip: wip/fix-dead32 d85ebecaa (6 commits on df9820af5, -61/+32)
- flutter analyze whole clean, ui_lint 0 new, format clean; merge-tree: 74 open PRs same conflict set as dev; clean vs dead-3112, split31-a..d, perf/results-3112
running: /tmp/d32/run.sh related tests (96 files) branch then base df9820af5
next: counts, TABLE.tsv, BODY/VERDICT, final branch refactor/dead-3112b, prbody/dead32-fix
done: prbody/dead32-fix 4b18f7b87 (READY, branch refactor/dead-3112b @ d85ebecaa) 2026-12-31T15:51:59Z
