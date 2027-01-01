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
