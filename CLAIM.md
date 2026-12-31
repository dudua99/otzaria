claim: split31d by worker 00-B at 2026-12-31T13:56:34Z
instructions: notes/dec31.md section split31c/split31d + notes/round29.md split29 rules
done so far: -
next: read claims of split31a-c, pick the next two longest lib files no open PR touches
progress 2026-12-31T13:57:49Z:
FILES (split31d): lib/tools/shamor_zachor/providers/shamor_zachor_progress_provider.dart (1205), lib/widgets/text/rtl_text_field.dart (1191).
Left for split31c (the next free ones by length, no open PR of the 70 open on 31.12 13:58Z touches them): lib/update/signature/openpgp.dart (1655), lib/search/seforim/seforim_backend.dart (1640). Not taken: fluent_icon_resolver.dart (one data table), find_ref_repository.dart (split31b skipped it), seforim_repository (31a), plugin_runtime_dispatcher + tabs_bloc (31b).
wip: wip/fix-split31d (not yet)
next: read the two files, plan subjects
progress 2026-12-31T14:04:33Z:
wip: wip/fix-split31d f9768896c5 (5 commits: rtl_text_field -> hard_break_controller / context_menu / caret_navigation parts; shamor_zachor_progress_provider -> mishnah_progress / column_writes parts)
done so far: split_check MISSING only 2 static-prefix lines (_logger -> ShamorZachorProgressProvider._logger), names 7->7; ref counts equal (only +4 ShamorZachorProgressProvider = 2 extension headers + 2 prefixes); ui_lint --check 0 (2 baseline entries moved to rtl_text_field_context_menu.dart, total same).
running: fork Actions Flutter Tests run 52978245491 on tmp/split31d-probe (= f9768896c5); dev baseline = run 52972018728 (tmp/split31b-dev = aa70ad07f, same dev). flutter analyze full running locally.
next: compare CI runs, app start under Xvfb (rtl field + shamor zachor screen), TABLE.tsv, prbody/split31d-fix, delete tmp/split31d-probe
progress 2026-12-31T14:12:33Z:
done: flutter analyze whole repo clean; app start (Linux Xvfb, lib v45) branch f9768896c5 vs dev aa70ad07f identical logs, errors=0 (Shamor Zachor screen + its RtlTextField: type, arrows, context menu). TABLE.tsv drafted.
running: CI run 52978245491 (branch) vs 52972018728 (dev).
next: compare CI job results + test counts, push refactor/split31-d + prbody/split31d-fix, delete tmp/split31d-probe

done: prbody/split31d-fix 315ac4144486e25dc408d5957c90e7449ccf32a7, branch refactor/split31-d f9768896c5 (2026-12-31T14:30:43Z). Note: tmp/split31d-probe (= f9768896c5, CI probe) could not be deleted from here (push --delete refused 403); the coordinator may delete it.
update 2026-12-31T14:39:43Z: prbody/split31d-fix now 55d37acb9 (VERDICT corrected: one new adjacent-line conflict with #8156 in tool/ui_lint/baseline.json; the first merge-tree check had not run)
