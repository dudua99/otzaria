PARTIAL
SCOUT, no branch: no change made in this run. Step 2 of notes/btn-nav3.md is done (N5, N7, N8, N9, N10 probed, normal 1 launch + weak 2 launches, --count-builds); step 1 is partly done (9 of the 15 partial files read further, see FILES.tsv). The real finding is a lead for the next unit (below) that needs a cause-finding run.

## Numbers (real app, Linux profile, v44, probe perf/action-probe-btn 6c34de0b1 + 3 new actions in nav_test.dart of this prbody; medians; normal n=5 samples of 1 launch, weak n=10 of 2 launches)
| action | normal reaction / max build / widgets | weak reaction / max build / lag_wait / widgets | verdict |
|---|---|---|---|
| N7 next segment (בראשית) | 97 ms / 10 / 3,269 | 232 ms / 115 / 206 / 15,150 | LEAD |
| N8 next chapter | 101 / 11 / 3,226 | 193 / 100 / 174 / 13,472 | LEAD (same) |
| N9 back after jump | 135 / 16 / 4,774 | 499 / 200 / 327 / 7,602 | LEAD (partly the setup jump's background work) |
| N5 toc search "פרק כ" (220 ms debounce by design) | content 509 / 27 / 5,842 | content 566 / 30 (2 samples 78-88) / 191 / 5,833 | fine-ish; row cost next |
| N10 search result jump | 156 / 22 / 6,745 | 160 / 18 / 79 / 5,223 | fine (file in #8046/#7939 hunks) |

## LEAD for the next unit (btn-nav4)
On weak, "next segment" builds the reader list ScrollablePositionedList + Viewport 5 times and 195 ReaderLineBlock/SmartTextWidget (normal: 1 time, 39) — same in both weak launches (15,150 = 15,150; next chapter 12,011 / 14,933). Plus a 210-290 ms UI block 2.0-3.0 s after the click with lag_wait 170-235 ms (other app threads on the one core). Questions: which state change rebuilds the whole list 4 extra times (UpdateVisibleIndices during the 250 ms ease animation of scrollToSourceLine? its settle jump after longLinesBuilt? the window/links load for the new region?) and what runs 2-3 s after a jump. Method: weak, --count-builds, one local debugPrintStack in the builder of the reader list (combined_book_screen.dart buildOuterList) — never committed. combined_book_screen.dart hunks of #8046 and perf/side-pane-reader-rebuild-btn-nav2 stay untouched.
Per-type lists: BUILT-TYPES.log.

## Not done
- Files still partial/no (FILES.tsv): alt_toc_sidebar_view (#8046), text_book_search_screen (#8046/#7939), section_search_utils (btn-search4), companion_books, html_link_handler + talmud_daf_locator (btn-toc pattern-1 sites), line_scroll_controller (#7939), text_book_screen, combined_book_screen.
- 5 interleaved launches: no candidate was implemented, so none were needed.
Raw: nav3-normal.tsv, nav3-weak.tsv, MEDIANS.txt; scenario nav_test.dart (actions "toc search", "back after jump", "search result jump" added).
