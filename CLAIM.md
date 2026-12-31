claim: fix-a11y31
time: 2026-12-31T07:47:36Z
worker: 00-E
instructions: FIX.md + notes/dec31.md section a11y31
plan: read prbody/winreader30-fix, winsem30, wincaret30, PR #8576; find proven a11y gaps with failing semantics tests; build first three branches; TABLE.tsv + MANUAL.md
heartbeat: 2026-12-31T07:51:50Z
done so far: winreader30 TABLE read (rows 1-3,9 = winsem30; 5 = wincaret30). Gaps chosen (proven by grep, tests next): G1 search-results MergedSiblingsSection toggle has no expanded state (tantivy_search_results.dart ~1880); G2 reader heading lines (<h1-6>) have no header semantics; G3 search card with preview on: activation only toggles preview, no 'open' semantics action. Listed only: context-menu action on reader lines, PDF text select, high contrast (MediaQuery.highContrastOf unused).
next: failing semantics tests per gap on branches fix/a11y-*-a11y31
heartbeat: 2026-12-31T07:56:03Z
done: G2 headings: branch fix/reader-heading-semantics-a11y31 (local) test commit + fix in SmartTextWidget._withHeadingSpacing (Semantics header+headingLevel); test 10/10 after, 8 fail before. Env: apt libgtk-3-dev needed.
next: push wip/fix-a11y31, cost measurement (nodes/frame, 20k lines), G1 siblings expanded (ExpandingChevron), G3 search card open action
heartbeat: 2026-12-31T08:04:00Z
done: G2 pushed wip/fix-a11y31 (= fix/reader-heading-semantics-a11y31). Cost (20k-line ListView of SmartTextWidget, 1/20 heading, semantics on, 200 jumps): nodes 33/39 base = 33/39 branch; ms/frame base 18.06/16.75/16.10, branch 15.74/16.51/17.09 (noise). Related suites (91 files importing SmartTextWidget) running branch+base: logs /tmp/g2-*.log (local).
done: G1 siblings expanded: wip/fix-a11y31-g1 (test fails on dev: missing isButton,hasExpandedState; fix = Semantics(button)+ExpandingChevron in MergedSiblingsSection).
next: G3 = AppContextMenuRegion custom semantics action 'תפריט הקשר' (reader lines etc.), worktree ../g3; then suites, BODY/VERDICT/TABLE/MANUAL
heartbeat: 2026-12-31T08:19:50Z
done: G2 fix commit a562e13a6 pushed wip/fix-a11y31 (earlier push had only the test). G2 suites: branch +1413 -3, base +1403 -3 (same 3 helper files without main).
done: G3 = wip/fix-a11y31-g3 d956adb56 (AppContextMenuRegion Semantics customSemanticsActions 'תפריט הקשר' -> showMenu; arb + catalog). analyze/format/ui_lint clean on all 3.
running: G1 suite (80 files) on ../g1, G3 suite (110 files) on ../g3, base union 189 files -> /tmp/g1-branch.log /tmp/g3-branch.log /tmp/g13-base.log (local)
next: merge-tree vs open PRs, G3 cost measurement, BODY/VERDICT/TABLE/MANUAL
heartbeat: 2026-12-31T08:29:56Z suites still running (no failures yet); TABLE/MANUAL drafted in scratch
heartbeat: 2026-12-31T08:47:43Z
done: suites G1 +1750 -0 (81 files), G3 +2203 (-1 = heading test file absent on that branch). merge-tree vs 45 open PRs: no new conflict (3 branches).
COST G3 (20k lines each wrapped in AppContextMenuRegion, debug harness, 200 jumps): nodes 33/39 = base; ms/frame g3 24.3-26.2 vs without 21-24 (+~1.5ms, also with semantics off); caching map did not help (reverted).
next: wait base union log /tmp/g13-base.log, then prbody/a11y31-fix (BODY, VERDICT, TABLE.tsv, MANUAL.md, COST.txt), push final branches
done: prbody/a11y31-fix 2d2218278 (READY; branches fix/context-menu-semantics-action-a11y31 d956adb56, fix/reader-heading-semantics-a11y31 a562e13a6, fix/search-siblings-expanded-a11y31 37de6f392)
