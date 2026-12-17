2026-12-17T19:22:27Z worker 00-D: fix 7617b per FIX.md + notes/7617b.md
2026-12-17T19:33:58Z progress:
wip: wip/fix-7617b 2a2a699e2
instructions: FIX.md + notes/7617b.md
done so far:
- test commit d4983d3a1 (unfollowable_link_plain_text_test.dart + canFollow group in html_link_handler_test.dart) fails on upstream/dev e9d50c3de (3 failures)
- fix commit 2a2a699e2: HtmlLinkHandler.canFollow + TextRendererService._dropUnfollowableHrefs at end of processText; new tests pass
- env: apt libgtk-3-dev needed for super_native_extensions native assets; flutter 3.50.1
next: related suites branch vs base (124 files: grep importers of text_renderer_service/html_link_handler/smart_text_widget + test/widgets/smart_text + test/utils/text), analyze/format/ui_lint, merge-tree, real shots per SHOTS.md
