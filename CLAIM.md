claim: fix-split39
time: 2027-01-01T05:36:14Z
worker: 00-C
instructions: FIX.md + notes/jan01.md section split39/func42 + notes/dec31.md split31d/split32/"split* rows" + rules of split33
plan: base refactor/round-0101; split the next long files not touched by the twelve branches or func41
progress 2027-01-01T05:42:27Z:
wip: wip/fix-split39 d00cd9d26a
done so far:
- candidates (lib >800 lines, no open PR, not in round-0101 / func41 / our unmerged branches since 27.12): unclean_exit_detector, legacy_word_properties, about_settings_tab (baseline entries stay)
- unclean_exit_detector.dart 817 -> ~600: session_lock.dart, crash_candidate.dart, auto_crash_report_throttle.dart (3 commits, exports kept)
next: legacy_word_properties.dart (sprm part), then about_settings_tab.dart (only classes without baseline entries), then proofs (split_check, refs, analyze, tests branch vs round0101, Xvfb start)
progress 2027-01-01T05:45:32Z:
wip: wip/fix-split39 f2f30c4893
done so far:
- 5 move commits on top of refactor/round-0101 d0074bfd3a: unclean_exit_detector 817->604 (session_lock, crash_candidate, auto_crash_report_throttle), legacy_word_properties 836->680 (legacy_word_property_models), otzaria_search_field 814->734 (otzaria_search_action)
- split_check OK (MISSING 0, names 55->55), refs equal +1 export line each, analyze only pre-existing pairs error, ui_lint 0 new
- skipped: about_settings_tab (baseline pins the main widgets), error_reports_panel (rep8645 WAIT-MAINT on the edit code)
running: flutter test -j 2 on the 56 related test files, branch (/tmp/s39) and round0101 (/tmp/s39base); logs /tmp/t39*.log
next: compare counts, Xvfb app start, TABLE.tsv + BODY + VERDICT, push refactor/split39
heartbeat: 2027-01-01T06:00:35Z (loop)
done: prbody/split39-fix 29fc56c09df6d0641087461dd28697c2c220e7c8 (refactor/split39 f2f30c4893)
