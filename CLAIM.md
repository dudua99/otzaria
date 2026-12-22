claimed: 2026-12-21T23:44:12Z by worker 99-U7
what: independent QA of prbody/7973-fix (fix/find-ref-acronym-initials-tail-7973 @ 46c1439ce)
wip: wip/qa-7973 (none yet)
instructions: QA.md + notes/7973.md
next: setup, fail-on-base, suites

update 2026-12-21T23:48:59Z:
done so far: fail-on-base OK (2/3 fail on a1ec75174, pass on branch); merge-tree clean vs dev 96f094866 and no new conflict vs 56 open PRs
next: suites -j 1 running (/tmp/w/qasuite.sh: test/find_ref + importers on branch & base), then analyze/format/ui_lint, review, prbody/7973-qa

update 2026-12-21T23:58:39Z:
done so far: fail-on-base OK; merge-tree clean; analyze/format clean; ui_lint same as dev; suite branch 1445/~6/-0; alias-rule audit on v44: 860 aliases/572 books, all book-identity tails
next: base suite (running), then prbody/7973-qa READY
done: prbody/7973-qa ee9f6df2741f5ce3f67572d607d24f67b3cd0084 (READY)
