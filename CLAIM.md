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
