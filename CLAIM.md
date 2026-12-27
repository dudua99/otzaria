claim fix-rb7669
started: 2026-12-27T09:56:17Z
worker: 00-W5
what: queue item rb7669 per QUEUE.md + FIX.md
wip: wip/fix-rb7669 b0a3055b5dced6a9a83a35673fadae91e386d293
instructions: QUEUE.md row rb7669 + FIX.md
done so far:
- rebased pr/7669 (829dd9c8e) on upstream/dev e34af2750; one conflict in printing_screen.dart (commit 5f0dbc816): kept dev's paragraph flow, applied turSeifLettersOnly inside the text computation
next: flutter test test/printing + touched tests, analyze, then force-with-lease push to feat/commentary-marker-spacing-4394f
