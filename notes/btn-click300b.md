# btn-click300b — the same for the three lists of search results (24.12, coordinator)

Read notes/btn-click300.md (dangers 1, 2, 5, 6!) and prbody/btn-click300-fix VERDICT ("Next"). Build on `perf/first-click-now-btn-click300` (its QA head
when it is there; the widget is lib/widgets/misc/first_tap_now.dart), own branch `perf/first-click-now-search-btn-click300b`.
Today every click on a result waits 300 ms before the preview changes. The usual flow is: pane open, click through one result after another. Exactly this
flow is safe to do at once; everything else stays as today:
- at once ONLY when the preview pane is already open AND shows another result AND the click is a plain left click;
- pane closed (the first click opens it and moves the list) or the clicked card is the one shown (the click closes the pane) → wait as today.
  The decision is taken at the moment of the click from `widget.tab.previewTarget.value`, not at build time.
For a click that became a double click: the preview load that the first click started must be dropped (no late focus request
`_arrowNavFocusNode.requestFocus`, no late pane content, no error), the book opens once, and what remains on the search tab when the user comes back is
what is there today (today: the pane still shows the PREVIOUS result; decide by evidence what is least surprising; a different end state must be written
in the BODY). SearchFeedback in the semantic list: a click that became a double click sends exactly the events of today.
Three lists: tantivy_search_results.dart (1554-1576 and the grouped siblings 1799-1806), external_search_results_section.dart 856-862,
semantic (semantic_result_card.dart 86-87 / semantic_search_results_screen.dart 980-985). InkWell's ripple, focus and keyboard stay.
Measure with the probe: click on another result with the pane open → new preview shown, before/after, normal + weak; the search index is needed
(fetch_real_library.sh with the prebuilt index as btn-search did). Tests per danger. Result prbody/btn-click300b-fix.
Numbers of btn-search (24.12, normal, profile build): click → preview target 536 ms warm / 565 cold, ~300 of it is the double-tap wait. Its scenario S10 is in
prbody/btn-search-fix scenarios/. Its verdict says "maintainer decision" for a preview that flashes before a double click opens the reader: this is why
the rule above limits the change to an open pane that shows another result. #8046 changes the same files → only build and measure; the PR waits for its merge
unless your hunks do not touch its hunks.

24.12 14:05: the weak profile was wrong until now → read section 11 of notes/btn.md, merge perf/action-probe-btn (>= 68c650bb3) and measure weak again, before and after.

## COORDINATOR 24.12 16:05
FirstTapNow loses real double clicks on weak (46/50). The fix (event timestamps instead of timers, + busy time) is described at the end of notes/btn-click300-qa.md and is made on perf/first-click-now-btn-click300 by the QA unit: rebase on its new head before you finish, do not write a second version. The same 200 real double clicks are required for the three result lists.

## COORDINATOR 24.12 16:40 — result read (branch 7ee4e877e), NOT accepted as is
Switching between results 591 → 169 ms is the most common action of the search tab and is worth having. But a double click on another result became slower
(424 → 496 warm, 581 → 699 cold) and notes/btn.md section 0 says: no action may get worse. So no PR yet. The cost is the preview pane building its reader
exactly when the second click arrives. Next step (unit **btn-click300c**, after the PR of btn-click300 is open and #8046 is merged; rebase on both):
1. First click at once: the card is selected and the pane shows the title/place of the new result, and the DATA of the preview starts to load (off the UI
   thread, or through what the opened reader will use as well). The reader widgets of the pane are built only when no second click can come any more
   (`kDoubleTapTimeout`) or — measure — as soon as the thread is idle for one frame after the data came.
2. Second click: the pane must not build anything; the opened book uses the data that is already loaded instead of reading it again (today + 12,600 reads).
3. Accept only if, alternating before/after/before/after with ≥ 5 launches each: double click not slower than dev within the noise, single click text ≥ 100 ms
   earlier than dev, reaction (selection) < 200 ms. If 2 makes the double click FASTER than dev, say so. Otherwise: drop, and write it here.
