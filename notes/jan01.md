# 01.01.2027
The rules of notes/dec31.md stay. No new work on crashes or hangs, none on accessibility, no issue that is assigned to another person.

## shots8669
Branch fix/calendar-no-reminder-8669 @ ef222c944d, QA READY. The comment REAL SHOTS NEEDED in prbody/rem8669-qa:BODY.md says what to show: before (dev) and after, real app on Linux under Xvfb, Hebrew. Publish in qa-shots/8669, put the picture links into BODY.md instead of the comment, result prbody/shots8669-fix with the whole BODY.md.

## rep8626
#8626: read the issue, find the book and the line in library v45 (and v44), compare with the source text of Sefaria/Otzaria: is the word missing in the data, lost in the import (SeforimLibrary) or only in the display (a mark or tag swallowed)? The display is ours: fix with a failing test, branch fix/missing-words-8626. Data or import: say exactly where, with line id and the raw text, and which repository. #8662: which books, are they in the library under another name? No comments.

## rep8366
For each of #8366 (search result narrowed to the Talmud still brings others), #8352 (notes), #8414 (quick copy): reproduce on dev with library v45 as the reporter wrote. A fault: failing test, smallest fix, one branch per issue (fix/<short>-<number>), result prbody/fix<number>-fix. Not a fault but a wish: one line with the smallest possible change and the question to the maintainers. Look first whether it is solved already (commit). No comments.

## union0101
perf/round-0101 @ 65bc22bddf on dev b9993cfda. flutter analyze; full suite -j 2, in parts if the time is short, every part also on dev; only failures that dev does not have count. Name the pair of commits that causes one.

## speed43 / speed44 / speed45
Quality first: nothing the user sees may change. Read the older TABLE.tsv files first, do not measure again what they settled. A counting test that fails on dev before every change. Only work that is really removed, no cache that only hides it.
- speed43: opening a second window, moving a tab to another window, switching a workspace with 20 tabs, restoring at the start.
- speed44: opening every tool for the first and second time, every letter typed in gematria, dictionary and acronyms, changing a unit in the measures.
- speed45: the app open for 10 minutes with a text book, a PDF and the calendar, no input: which timers, pollers, streams, database reads, file checks and frames run, what for, and what can wait or stop. One core. Table: source (file:line), how often, cost, needed or not and why.
