claim qa-split31a
start: 2026-12-31T14:37:05Z
worker: 00-D
instructions: QA.md + notes/dec31.md split31 + notes/round29.md split29 rules; fix branch refactor/split31-a @ ddc7a7977
next: read notes, set up flutter, split_check, review
progress 2026-12-31T14:38:33Z:
- split_check aa70ad07f..ddc7a7977: MISSING 0, ADDED code 0, names 17->17, OK
- all moved methods were already in extension BookAcronymRepository on dev (2303-3965): extension->extension split, no dispatch change
- no show/hide imports, no source-as-text readers
running: fork CI Flutter Tests run 52983272787 on tmp/split31a-qa (ddc7a7977); dev reference run 52972018728 (aa70ad07f)
next: flutter analyze, ui_lint, related tests migration/find_ref locally, merge-tree open PRs, app start Xvfb
running 2026-12-31T14:44:23Z: related tests (201 files importing seforim_repository/find_ref) branch then base aa70ad07f: /tmp/rel_run.sh, logs /tmp/rel_branch.log /tmp/rel_base.log
progress 2026-12-31T14:58:08Z:
- flutter analyze whole project clean (81s); dart analyze clean at each of the 5 commits; format clean; ui_lint --check 0 new
- refs of 40 moved names dev==branch (SeforimRepository +3 = extension headers)
- no member name shadowed by a top-level name (lexical lookup unchanged)
- merge-tree vs 72 open PRs: same conflict set as dev (3036 6220 6283 6319 8072 8337 8339 8528), none touches the folder; clean vs dev df9820af5
running: CI run 52983272787; local related tests rerun (gtk-dev installed)
next: compare CI counts with dev run 52972018728, write prbody/split31a-qa
heartbeat: 2026-12-31T14:59:26Z (loop)
progress 2026-12-31T15:05:05Z:
- CI run 52983272787 (ddc7a7977): all jobs success. passing test lines 53716 vs dev run 52972018728 53718; the 2 missing = plain_text_book_off_main_isolate_test + pdf_personal_note_viewer_test failed first run, passed on CI's automatic rerun (flaky, unrelated); every other test name identical
- local related 201 files on branch: +3699 ~11 -9 (2 helper non-test files + 7 root/readonly env)
running: same on base (/tmp/rel_base.log)
next: base counts, rerun the 2 flaky files 3x branch+dev, write prbody/split31a-qa
heartbeat: 2026-12-31T15:14:28Z (loop)
done: prbody/split31a-qa 1d97be40f (READY, no new commits; fix branch head ddc7a7977) 2026-12-31T15:19:23Z
update 2026-12-31T15:28:32Z: prbody/split31a-qa 09dc43e1d now NOT READY / WAIT 8625 (our PR #8625 opened 15:00Z conflicts in seforim_repository.dart AltToc part)
