claim: qa-8192
worker: 00-G
started: 2026-12-25T09:46:53Z
instructions: QA.md + notes/in/8192.md
heartbeat: 2026-12-25T09:54:31Z
done so far: diff reviewed; found bug: links_list_view setState(() => map.remove()) returns Future -> assertion, no refresh after note change (debug). Pushed 95fa881b2 (test) + 0c9fa5da3 (fix) to fix/personal-notes-in-panels-8192.
next: related tests (59 files, /tmp list = test/widgets/commentary + importers of touched files) branch head 0c9fa5da3 vs base upstream/dev with branch test files; analyze/format/ui_lint ok at ee6d88385; merge-tree vs PRs clean; write prbody/8192-qa
done: prbody/8192-qa 59ad245b6f9660b1d7acb0e6729341d2ae09a13c (2026-12-25T10:02:44Z)
