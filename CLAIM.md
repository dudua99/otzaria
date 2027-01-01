claim qa-keyed8239
time: 2027-01-01T06:58:01Z
worker: 00-D
what: independent QA per QA.md of prbody/keyed8239-fix, branch fix/semantic-offline-prepared-keyed @ f03b17d2b
instructions: QA.md + notes/jan01.md keyed8239
wip: wip/qa-keyed8239
next: read fix, fail-on-dev, tests semantic vs dev
progress 2027-01-01T07:04:26Z:
done so far:
- code review of f03b17d2b OK (mirrors needsDownload branch + version rule of _performKeyedJob).
- fail-on-dev: new test fails on dev (Expected true Actual false), passes on branch.
- pushed QA tests d7a76c240 on fix/semantic-offline-prepared-keyed (4 tests: same version -> false, library not installed yet -> false, no prepared -> false, raw release files -> true + installs fromDrive). keyed_update_test: branch +30, dev +28 -2 (the two positive ones).
next: semantic + settings panel tests branch vs dev as user tester (/tmp/runt.sh), analyze/format/ui_lint, merge-tree vs #8510 and open PRs, write prbody/keyed8239-qa.
done: prbody/keyed8239-qa a45f565 (2027-01-01T07:18:11Z) READY, branch head d7a76c240
