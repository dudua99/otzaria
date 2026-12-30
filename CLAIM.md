claim: qa-regex8514
time: 2026-12-30T09:09:59Z
what: independent QA per QA.md of prbody/regex8514-fix (branch fix/regex-main-isolate-8514 @ 8d9ef12f5)
instructions: QA.md + notes/pal30.md section regex8514
2026-12-30T09:23:28Z wip: wip/qa-regex8514 996a9faff
done so far:
- found: request arriving during a load that then throws was dropped (dev loads it); test cee185da8 fails on 8d9ef12f5, fix 996a9faff
- 7 own break tests (publish during load, listener right after emit, microtask behind completion, close during load) pass
next: related suites branch vs dev (-j 1), merge-tree, prbody/regex8514-qa
2026-12-30T09:24:59Z done: prbody/regex8514-qa (NOT READY covered by #8519), branch head 996a9faff
2026-12-30T09:34:41Z done (updated after pal30 regex8514-qa): prbody/regex8514-qa, branch fix/regex-main-isolate-8514 @ 6d1b8455d
