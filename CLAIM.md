claim: sweep0101 (worker 00-C) 2027-01-01T02:27:20Z
instructions: WORKER.md + notes/jan01.md section sweep0101 + dec31.md rules
plan: list open issues via search API (comments API blocked here: 403), match PRs by search, table TSV + BODY/VERDICT -> prbody/sweep0101-fix
wip: wip/fix-sweep0101
progress 2027-01-01T02:29:42Z: 235 open issues listed (search API); PR lookup per issue running; 62 issues have no QUEUE row, 42 of them not in audit31 tables; downloading library v44 DB to check linker reports 8039/8136 (v45 release has other asset names)
next: TABLE.tsv of every open issue without an open PR + BODY/VERDICT -> prbody/sweep0101-fix
done: prbody/sweep0101-fix 585e29d13 2027-01-01T02:39:32Z
