2026-12-17T19:22:27Z worker 00-D: fix 7617b per FIX.md + notes/7617b.md
2026-12-17T19:33:58Z progress:
wip: wip/fix-7617b 2a2a699e2
instructions: FIX.md + notes/7617b.md
done so far:
- test commit d4983d3a1 (unfollowable_link_plain_text_test.dart + canFollow group in html_link_handler_test.dart) fails on upstream/dev e9d50c3de (3 failures)
- fix commit 2a2a699e2: HtmlLinkHandler.canFollow + TextRendererService._dropUnfollowableHrefs at end of processText; new tests pass
- env: apt libgtk-3-dev needed for super_native_extensions native assets; flutter 3.50.1
next: related suites branch vs base (124 files: grep importers of text_renderer_service/html_link_handler/smart_text_widget + test/widgets/smart_text + test/utils/text), analyze/format/ui_lint, merge-tree, real shots per SHOTS.md
2026-12-17T19:45:58Z progress:
wip: wip/fix-7617b edca8251b
done so far:
- fix needs decodeHtmlEntities on href (section-source links are HtmlEscape'd: otzaria:&#47;&#47;anchor) — section_source_link_test caught it; fixed in wip
- text_renderer_service_test fixtures href="x" -> "#x" (dummy dead link in sup tests)
- base suite (121 files + 2 support files that fail to load as tests): +1963 -2
- merge-tree vs 72 open PRs: no new conflicts
- shots env: WPE+lunar libs+libjpeg in /opt/wpe-sdk, library v43 (sha verified), book 7502 lines 616/618 'לשאלה' dead links; real link: שמירת שבת כהלכתה - מפתחות lines 40-44
next: branch suite rerun (/home/user/branch2.log), BEFORE shots running (scripts/run_phase.sh before /home/user/base), then AFTER, push qa-shots/7617-real, final branch fix/unsupported-link-plain-text-7617, prbody/7617b-fix
heartbeat: 2026-12-17T19:49:16Z (loop)
2026-12-17T19:58:37Z done: prbody/7617b-fix 52997a7f1 (branch fix/unsupported-link-plain-text-7617 @ adf14a45c, shots qa-shots/7617-real @ 829dfdc55) — VERDICT READY
