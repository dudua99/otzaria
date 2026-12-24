# btn-comm3 — partial findings (99-U7, 24.12 ~14:45Z)

## F (commentators tab, line click inside the same chapter) — REAL and expensive on Tanakh
Code chain (dev cd5783445):
- commentators_tab_screen.dart:762 BlocConsumer listener, listenWhen = shouldNotifyCommentatorsTabListener (:127, prev.selectedIndex != curr.selectedIndex)
  -> _onChapterSelected (:651) -> _loadLinksForChapter (:659) -> LoadAllLinksForIndices(ch.index .. chapterEnd, clamp 3000) EVERY time, same chapter or not.
- text_book_bloc.dart:3989 _onLoadAllLinksForIndices -> _loadLinksInBackground(force: true, forceLoadAll: true) (:3541):
  force skips _shouldLoadLinksForState and _isLinksWindowSufficient; forceLoadAll => targetBookTitles null (ALL targets);
  window = _calculateLinksWindow (:2046) = chapterStart-150 .. chapterEnd+200 -> repository.getBookLinksInRange -> provider.getLinksForBookRange
  -> _ApplyLinksWindow(retainLines: null) => new state.links => buildWhen (prev.links != curr.links) rebuilds the tab.
Measured (harness comm3_bench_test.dart, real v44 read-only, the 6 release link indexes verified; normal, warm median of 7 / cold):
| book | chapter lines | window | links read | warm ms | cold ms |
| בראשית | 1-32 (ch. 1) | 0-232 | 35,665 | 576 | 631 |
| ברכות | 16-35 (daf) | 0-235 | 5,407 | 93 | 100 |
| משנה ברורה | 18-27 (siman) | 0-227 | 643 | 11 | 23 |
| בית יוסף | 2-18 | 0-218 | 455 | 9 | 14 |
=> every line click in בראשית with the commentators tab shown = ~0.6 s DB+decode (weak x4-6) + a new links list + tab rebuild, for links already held.
Why a naive skip is NOT safe (quality): after the tab's all-target load, the reader's own window loads (shown targets only) can REPLACE state.links
(_ApplyLinksWindow replaceExisting when _appliedLinks.signature differs, text_book_bloc.dart ~3647) — then the all-target chapter links are gone and the
tab must reload. The tab only sees state.links; "same chapter as last request" alone would show missing commentators. Needs a signal "the all-target
links of window [a,b] are still applied" — the bloc knows it (_appliedLinks.signature, _loadedLinksStart/_End), the tab does not. Note says do not edit
text_book_bloc.dart (open PRs #8144 1225-1290, #8046 1339, #7528 484/1059/1078/1269; the lines needed here ~2046-2071, ~3541-3660, ~3989 are outside those hunks — check merge-tree).
Candidate designs for the next run:
 (a) in the tab: remember (book, chapterStart, count) of the last request AND the identical() state.links instance seen in the first state after
     linksLoading went false following that request; skip when the chapter and the links instance are the same. Needs a listener on links/linksLoading too.
 (b) in the bloc (outside held hunks): in _onLoadAllLinksForIndices, return when _loadedLinks* covers the window exactly with the ALL-target signature
     and _appliedLinks.signature == that signature (exact cover, not the threshold of _isLinksWindowSufficient). Count test: 2 clicks in the same chapter
     = 1 getBookLinksInRange.
 Then the real-app probe numbers (scenario: commentators tab as a pane of a combined tab next to the reader, btn-comm2 comm_tab_test.dart failed setup).
## C, D — not started.
