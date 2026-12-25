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

interrupted: 2026-12-24T22:51:25Z run time budget of worker 99-U9 ended (planned stop). Take over normally.
wip: wip/fix-btn-tools2 7dea418b8 (btn-tools2/: FILES.tsv, tools2_test.dart, dev-normal.tsv, dev-weak.tsv, TABLE-normal.md, TABLE-weak.md, s.py, run1.sh/run2.sh)
done so far (adds to the list above):
- weak, 3 launches x (cold + 2 warm), dev 6bd20bed1: open tikkun korim max frame build 373 (cold) / 388 (warm) ms, ui_block 451/573 ms, content 939/245 ms = OVER budget (main candidate). Others: shamor zachor build 120/42, aramaic 107/81, acronyms 18/55, biographies 42/24 ms (ui_block 98-397, partly software raster/llvmpipe; see notes/btn.md 113/131).
- lead for tikkun korim: 18,996 widgets built on open, 2,716 RenderParagraph.getDryBaseline (dry-baseline path of RenderFlex, flex.dart 978/1061 in Flutter 3.50.1). Baseline Rows: reader_row.dart:524, stam_word.dart:250. Who requests dry layout is NOT found yet: a stack print in box.dart getDryBaseline did not fire in test/tools/tikkun_korim/view/reader_page_test.dart -> try tikkun_korim_screen_test.dart or the real app (local SDK patch, never committed).
next: 1) find the dry-layout caller (see above) and whether all 2 columns x all rows of the page are built at open (StamWord 678 + NikudWord 678 = one page?); 2) typing actions in the 3 search fields; 3) read all 92 files into FILES.tsv + ACTIONS.tsv for the 143 handlers.

takeover: 2026-12-25T07:43:06Z from 17d54d2599e9b3ffcc276cef5adf6290992745d7 by 00-W1
heartbeat: 2026-12-25T07:52:06Z 00-W1
wip: wip/fix-btn-tools2 7dea418b8 (unchanged so far)
done so far (00-W1):
- env set up in fresh container (flutter 3.50.1, probe env, native deps); library v44 fetch running
- widget test: ReaderPage with 60 synthetic lines makes 0 RenderParagraph.getDryBaseline calls -> the 2,716 calls come from somewhere else on the screen (special rows / header / panels), not reader_row
next: diagnostic real-app build with a local stack print in RenderParagraph.computeDryBaseline (SDK copy only) to name the caller; then fix + count test; then 5+5 normal/weak
heartbeat: 2026-12-25T08:07:08Z (loop 00-W1)
heartbeat: 2026-12-25T08:22:11Z (loop 00-W1)
done: prbody/btn-tools2-fix dc1627a (PARTIAL: open tikkun korim taken apart, no change worth it; wip/fix-btn-tools2 7fd63aba9 btn-tools2/00W1) 2026-12-25T08:25:17Z
