claimed: 2026-12-21T23:44:12Z by worker 99-U7
what: independent QA of prbody/7973-fix (fix/find-ref-acronym-initials-tail-7973 @ 46c1439ce)
wip: wip/qa-7973 (none yet)
instructions: QA.md + notes/7973.md
next: setup, fail-on-base, suites

update 2026-12-21T23:48:59Z:
done so far: fail-on-base OK (2/3 fail on a1ec75174, pass on branch); merge-tree clean vs dev 96f094866 and no new conflict vs 56 open PRs
next: suites -j 1 running (/tmp/w/qasuite.sh: test/find_ref + importers on branch & base), then analyze/format/ui_lint, review, prbody/7973-qa
