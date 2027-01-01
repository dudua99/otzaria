claim qa-split39
time: 2027-01-01T06:37:35Z
worker: 00-D
what: independent QA per QA.md of prbody/split39-fix, branch refactor/split39 @ f2f30c4893 (base refactor/round-0101)
instructions: QA.md + notes/jan01.md split39 + split29/split33 rules
wip: wip/qa-split39
next: setup flutter, split_check, suites branch vs base
progress 2027-01-01T06:39:18Z:
done so far:
- split_check round-0101..split39 (f2f30c489): MISSING code 0, ADDED code 3 (the export show name lines), NAMES 55->55, each new file 1 block.
- refs of the 9 moved names lib/test/integration_test/tool: +1 each (export line) = OK.
- merge-tree vs upstream/dev 1c6c0fe91 clean (dev already in branch); only unmerged PR head touching the files is #8306 (already squash-merged) -> no open-PR conflict.
next: flutter 3.50.1 installing; analyze + format + ui_lint; tests importing the touched files branch vs base round-0101.
done: prbody/split39-qa f0b9880 (2027-01-01T06:57:40Z) READY
