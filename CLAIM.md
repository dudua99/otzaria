claim: fix-hang8585 by worker 00-F at 2026-12-31T07:05:04Z
instructions: FIX.md + notes/dec31.md section hang8585
plan: prove (1) backfillMissingLineRefIndexes off UI on dev (a2b635ccd5); (2) BookTitleIndex.installTitles / ReferenceBooksCache._loadInternal cost on UI isolate; fix if >50ms.
wip: wip/fix-hang8585 (not yet)
next: setup flutter, read code
