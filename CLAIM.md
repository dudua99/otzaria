claim: 2027-01-01T20:13:04Z worker 00-B
item: lowpath0101 (notes/jan01.md section lowpath0101)
instructions: FIX.md + notes/jan01.md lowpath0101 + prbody/wincheck0101-qa BODY
next: find a real user case for Lowercase of Inno on Hebrew paths
2027-01-01T20:17:04Z progress:
wip: wip/fix-lowpath0101 c7077fed5 (probe tool/lowpath0101 + tmp workflow; fix not committed yet: AsciiLowercase in PathValueContains/RemoveAppFromPathValue of otzaria.iss + otzaria_full.iss)
- analysis: LibraryPathsOverlap / GetLibraryIndexPath / PathStartsWith / IsPathUnder: no reachable user case (roots ASCII, index/staging names ASCII); GetLibraryIndexPath only via a stale db-path record
- reachable: uninstall RemoveAppFromPathValue removes another Hebrew PATH entry of the same shape; install PathValueContains skips adding {app}
- run: tmp/lowpath0101-run1 (windows-2025 probe dev vs fix), output tmp/lowpath0101-out-<run>
next: read probe output, commit test+fix on fix/installer-hebrew-paths-0101, test/installer, prbody
2027-01-01T20:33:29Z done: prbody/lowpath0101-fix 7f46958ee (branch fix/installer-hebrew-paths-0101b @ d52421753)
