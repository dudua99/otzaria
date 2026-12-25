claim: fix-8215
worker: 00-B
started: 2026-12-25T08:22Z
instructions: FIX.md + notes/in/8215.md
wip: wip/fix-8215 (WIP history); clean branch local fix/find-ref-tractate-temura-8215 = test b99f09d8bd + fix 38446d95a2
done so far:
- real DB v44 probe (buildFindRefRepository, test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart harness):
  reported order (דברים ה ב first) = dev's order for "תמורה ה ב" -> the old #7199 bug, fixed on dev by 46a8c02675 (PR #7223, 13.12).
  still on dev 6e64afe72: "תמורה ה:" / "ברכות ב." / "שבת ה:" / "בבא קמא ה:" -> "משנה X פרק N" FIRST, Bavli daf second;
  "תמורה ה ע\"ב" -> Bavli daf first. So "."/":" amud mark does not get the amud ranking that ע"א/ע"ב get.
- failing test test/find_ref/find_ref_amud_mark_rank_test.dart (2/3 fail on dev), fix in find_ref_ranking.dart (FindRefRankQuery.amudCitation + citationMatch) + _rankResults.
- real DB 50 queries: all Talmud "X N:"/"X N." now daf first; Tanakh/Rambam/SA unchanged; only non-Talmud change "שמות כ." -> Zohar "דף כ." first (= dev's "שמות כ ע\"א").
- rejected alt: expanding "N." to "N עמוד א" (breaks בראשית א. etc).
next: related tests branch vs base (test/find_ref + importers), analyze/format/ui_lint, merge-tree, BODY/VERDICT.
heartbeat: 2026-12-25T08:38:15Z
done: prbody/8215-fix 4f09cf47d3b59cc5466a929fbdffaf0d6d9771c8 (branch fix/find-ref-tractate-temura-8215 @ af53f462d3)
heartbeat: 2026-12-25T08:46:54Z
