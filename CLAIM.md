claim fix-btn-tools2 by worker 99-U9 at 2026-12-24T22:24:48Z
instructions: notes/round24.md + notes/btn.md + section btn-tools2 of notes/btn-areas.md
task: btn-tools2 perf scout: tikkun_korim, shamor_zachor, aramaic_dictionary, biographies, dictionary, acronyms_dictionary
note: this run has ~45 min left; will push wip + next: before stopping

interrupted: 2026-12-24T22:36:18Z run time budget of this worker ended (planned stop, not a failure)
wip: wip/fix-btn-tools2 f44228272 (dir btn-tools2/: FILES.tsv 92 files / 41,796 lines, all 'no' except a partial read of dictionary_lookup_repository.dart; scenario tools2_test.dart; first normal run)
instructions: notes/round24.md + notes/btn.md (section 0 first) + section btn-tools2 of notes/btn-areas.md; probe = perf/action-probe-btn (prbody/btn-harness-fix VERDICT for setup commands)
done so far:
- handlers in the 6 dirs: 143 matches of onPressed/onTap/onChanged/... (grep in this CLAIM history); ACTIONS.tsv not started.
- scenario btn-tools2/tools2_test.dart works on dev 6bd20bed1 (copy into integration_test/action_probe/ of a worktree with the probe files): open each tool from the tools panel.
- normal, 1 launch, cold + 2 warm + builds: open tikkun korim content 227-353 ms, UI block 126-199 ms, 18,996 widgets built (RenderParagraph.getDryBaseline 2,716, StamWord 678, NikudWord 678) = the main lead; shamor zachor 206-359 ms / 6,319 widgets; aramaic 245-278 ms / 9,910; acronyms 204-265 ms / 6,359; biographies 178-212 ms / 6,613. Every action: not quiet within 15 s (7-8 s CPU, mostly software raster, see notes/btn.md 7).
next: 1) weak run of the same scenario (--cpu weak --runs 5 --no-build); 2) take apart 'open tikkun korim' (who calls getDryBaseline 2,716 times: lib/tools/tikkun_korim/view/widgets/reader_row.dart / engine/line_paginator.dart); 3) add typing actions in each search field (aramaic, acronyms, biographies) + shamor zachor book detail + tikkun export; 4) read all 92 files into FILES.tsv, ACTIONS.tsv rows for the 143 handlers.

resumed: 2026-12-24T22:36:33Z same worker 99-U9 continues (the interrupted line above is void) until ~23:15Z; running weak probe
