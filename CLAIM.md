claim fix-7625e
2026-12-22T07:59:47Z worker U1: per notes/7625e.md -> prbody/7625e-fix, patch to wip/7625e
instructions: notes/7625e.md + notes/7625t.md + prbody/7625t-fix
wip: wip/7625e (none yet)
next: clone otzaria_search_engine main, apply engine-7625t.patch from wip/fix-7625t
2026-12-22T08:01:50Z progress:
wip: wip/7625e ddb0fc8
done so far: engine main = v7.6.2 e5b040a (no move); 7625t patch applies cleanly; measurement harness written
running: cargo test --release --lib locate_ (first build of the engine, ~15+ min)
next: run measurement on library v41 index (~/.local/share/otzaria/index, see SHOTS.md for download) ; then variants advanced/fuzzy/regex + FRB codegen
2026-12-22T08:15:03Z progress:
wip: wip/7625e 596b5c3 (engine-7625e.patch = 3 commits on otzaria_search_engine e5b040a: fefb19c locate_facet_exact, a947b35 variants, 3db50c9 FRB codegen + cargo fmt)
done so far: main=v7.6.2 (no rebase needed); variants advanced/fuzzy/user_regex + locate_with helper, same params as search_* ; 6 locate tests pass; FRB 2.13.0 codegen done; measurement on v41 index (measure-run1.log)
running: cargo test --release --lib (full) + repo_hygiene
next: full-suite counts; BODY/VERDICT; step 4 (app prototype) maybe left for next worker
2026-12-22T08:20:18Z progress:
wip: wip/7625e 4169b9a (engine-7625e.patch = 4 commits on e5b040a, head 90bbb62)
done so far: variants + FRB + exact-above-cap (BoundedGroups keeps the best 50k) ; 6 locate tests ok; measure-run2.log (all flat checks yes)
running: full cargo test --release --lib + repo_hygiene (logs ~/e7625 local)
next: BODY/VERDICT prbody/7625e-fix; step 4 app prototype NOT started (design only)
2026-12-22T08:23:43Z progress: full engine suite 1224 passed/0 failed/36 ignored (with patch head 90bbb62); repo_hygiene ok. running: app prototype (local branch proto/search-window-7625e, integration_test/search_window_7625_proto_test.dart, pubspec_overrides.yaml -> local engine path, NOT committed)
2026-12-22T08:26:47Z done: prbody/7625e-fix 868c6d7 (patch wip/7625e 4169b9a, proto branch proto/search-window-7625e d9b9dd9eb, shot qa-shots/7625e-proto 2f3ea652f)
