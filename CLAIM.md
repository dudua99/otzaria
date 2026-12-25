claim: fix-8215
worker: 00-B
started: 2026-12-25T08:22Z
instructions: FIX.md + notes/in/8215.md
wip: wip/fix-8215 (not yet)
done so far:
- real DB v44 probe (buildFindRefRepository, test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart harness):
  reported order (דברים ה ב first) = dev's order for "תמורה ה ב" -> the old #7199 bug, fixed on dev by 46a8c02675 (PR #7223, 13.12).
  still on dev 6e64afe72: "תמורה ה:" / "ברכות ב." / "שבת ה:" / "בבא קמא ה:" -> "משנה X פרק N" FIRST, Bavli daf second;
  "תמורה ה ע\"ב" -> Bavli daf first. So "."/":" amud mark does not get the amud ranking that ע"א/ע"ב get.
next: find where ע"ב amud ranks daf entries (find_ref_repository.dart), apply to "."/":" marks; failing test first.
heartbeat: 2026-12-25T08:30:12Z
