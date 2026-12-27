claim fix-rb7669
started: 2026-12-27T09:56:17Z
worker: 00-W5
what: queue item rb7669 per QUEUE.md + FIX.md
wip: wip/fix-rb7669 b0a3055b5dced6a9a83a35673fadae91e386d293
instructions: QUEUE.md row rb7669 + FIX.md
done so far:
- rebased pr/7669 (829dd9c8e) on upstream/dev e34af2750; one conflict in printing_screen.dart (commit 5f0dbc816): kept dev's paragraph flow, applied turSeifLettersOnly inside the text computation
next: flutter test test/printing + touched tests, analyze, then force-with-lease push to feat/commentary-marker-spacing-4394f
heartbeat: 2026-12-27T10:15:21Z rebased OK, test/printing + 22 touched test files pass (761), analyze/format/ui_lint clean; running test/text_book test/widgets test/book_common (log /tmp/rb_wide.log)
done: prbody/rb7669-fix 93be9784c508c38ea1152b8c8f712ef50360f276 (PR branch now b0a3055b5)
