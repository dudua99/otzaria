claim qa-8215
UTC: 2026-12-25T08:53:15Z
worker: 00-A
what: independent QA of prbody/8215-fix per QA.md
progress 2026-12-25T09:05:41Z:
instructions: QA.md
done so far:
- fail-on-base: new test 1/3 on base 6e64afe72, 3/3 on branch af53f462d
- real DB v44 probe (36 own queries): gemara dot/colon now first; side effects: "שמות ג:" -> Zohar מתורגם דף ג: first (same class as author's שמות כ.), "פאה ב." -> Yerushalmi daf ב. first
next: related tests branch vs base (test/find_ref + importers), analyze/format, merge-tree vs open PRs
done: prbody/8215-qa 3fe2ee7f1 (2026-12-25T09:16:32Z)
