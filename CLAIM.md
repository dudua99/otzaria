claimed: 2027-01-01T16:59:24Z UTC by worker 00-G
what: wincheck0101 — Windows-only rows of prbody/smoke0101-fix TABLE.tsv on windows-latest (tmp/ workflow)
instructions: WORKER.md + FIX.md + notes/jan01.md section wincheck0101

progress 2027-01-01T17:05:30Z:
wip: wip/fix-wincheck0101 b3c4fedb5 (tool/wc0101/*, .github/workflows/tmp_wc0101.yml)
instructions: WORKER.md + FIX.md + notes/jan01.md section wincheck0101
done so far:
- rows "only Windows" of prbody/smoke0101-fix TABLE.tsv: #8516 touch kbd, #8536 minimise, #8464 hang diag, #8485 installer; #8576 skipped (accessibility stop)
- pushed tmp/wc0101-run1 -> Actions run 53170388623 (windows-2025, 110 min limit); results land in tmp/wc0101-out-53170388623
next: wait for the run, read C:\wc files from tmp/wc0101-out-53170388623, write prbody/wincheck0101-fix; tmp branches to delete: tmp/wc0101-run1, tmp/wc0101-out-*
heartbeat: 2027-01-01T17:20:33Z (loop, waiting on run 53170388623)
