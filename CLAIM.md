claim fix-heads8496
started: 2026-12-29T21:59:42Z
worker: 99-U1
instructions: FIX.md/QA.md + notes/new29d.md section heads8496
next: read spec
heartbeat: 2026-12-29T22:01:09Z
done so far: read spec + code (smart_text_css.dart h3 section/aliyah margins; sectionHeadingsHtml). Plan: widget-level px measurement with real fonts + real v44 lines of שמות (lines 0..5 + Parasha structure), regular / combined / page shape.
next: download v44 DB, extract שמות start lines, measure.
heartbeat: 2026-12-29T22:07:31Z
done so far: v44 DB: שמות lines 0 '<h1>שמות</h1>', 1 '<h2>פרק א</h2>', 2 verse; Parasha entries (שמות L0, ראשון L1) anchored at line 2 and lifted above line 1. Linux env set up (SHOTS.md). Running real app measurement (integration_test/shots_8496_test.dart, local only) on dev bcaafd11b.
next: read GAP lines from /tmp run log; decide rule.
heartbeat: 2026-12-29T22:27:01Z
done so far: real app dev bcaafd11b, v44, font 25, 1280x800: gaps שמות->פרשת שמות 10, פרשת->ראשון 0, ראשון->פרק א 20, פרק א->verse 12 (regular=combined=pageshape). wip/fix-heads8496: test 4d4612c55 (fails on dev by 10), fix 127d622aa (SmartTextWidget.belowSectionHeadings: top spacing = own bottom spacing).
next: AFTER real run, shots branch, related suites, prbody.
heartbeat: 2026-12-29T22:33:14Z
done so far: AFTER real run: 10/0/10/12 in all 3 views. shots qa-shots/heads8496-real d54d664b0. final branch fix/heading-under-section-heading-8496 pushed. merge-tree: no new conflicts (moved the param to avoid #8337/#3036). ui_lint clean.
next: suites branch vs base (/tmp/w/suite_*.log), prbody/heads8496-fix.
done: prbody/heads8496-fix d6d0578e0 (branch fix/heading-under-section-heading-8496 @ 76c9fed72) 2026-12-29T22:44:32Z
