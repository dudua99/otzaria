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

## toldot8662
Otzaria/toldot-gedolei-yisrael, data/entries/Q4669081.json, fields.works: missing are Yad Avraham (Shulchan Aruch, Yoreh Deah), Yad Eitan and Nachal Eitan (Mishneh Torah). The library v45 holds them under author 1353. Read the rules of that repository first (sources, editions, decisions of editing, queue) and how our merged PR #14 was made. Every work needs a real source that says it is his: no source, no entry, say so. Check how the titles must be written so that bookForWork of the app finds the books. Only this entry. Run the checks of that repository. Branch data/works-maskil-leeitan-8662.

## prcheck0101
For every open PR of dudua99 (not 8436, and the accessibility ones 8576 8595 8597 8598 8601 only to read): is there a word of a maintainer without an answer or not done; is the body still true after later commits; does it still do what the issue asks; is the fix perhaps in dev by now in another way; merge-tree and analyze after a merge with the newest dev. Table: PR, state, what is missing, who has to act. Repairs only as a proposal with a branch wip/prcheck-<PR>.

## speed46 / speed47 / speed48
Same rules as speed43 to speed45; older TABLE.tsv files first.
- speed46: every letter in the search field of the library, every filter, sorting, hidden books, a library with personal books.
- speed47: first opening of every settings page, every switch and slider: what is rebuilt, saved or read more than once.
- speed48: start after the library file was replaced: what is read, checked, hashed and built again, in which order, what blocks the first frame (AGENTS.md, startup path). Measure and a table first; code only where work is really not needed.

## dead0101
As dead32: proof for every removal (references in lib, test, tool, integration_test, plugins API, dynamic use by name). Nothing that a plugin can call. One commit per subject.
