# btn-reader2 qa — independent QA (NOT by the session that wrote it) (24.12, coordinator)

Branch `perf/reader-late-passes-btn-reader2` @ defe206010, prbody/btn-reader2-fix. I read the code: sound as far as I can see (exempt fields are read
only when the menu opens, `_anchorStyles` depends on `links` which stays a full clear, `_memoReader` keeps the parent from clearing the cache).
notes/btn.md section 0: look for ONE case where the user sees something worse. In this order:
1. **What the writer did not do:** equal content on real data. ≥200 places of the real v44 (Gemara, Chumash with teamim, Shulchan Aruch, a book with
   footnotes in the DB and one with inline notes, a personal book, continuous mode, books with divine names marked in the DB, books with word anchors):
   a real TextBookBloc on the real DB (or its recorded states), all late states in order → every built line's html + anchors + marks == a reader
   mounted directly in the last state. Also in other orders (commentators before links; divine names last; states in one frame).
2. The probe, "open text book" and "open gemara", normal and weak, ≥5 launches on each side: widgets built and frame build time after the first
   content frame. Do not use ui_block_ms on weak (notes/btn.md, correction).
3. Captured `state` in closures of a kept item. Go through EVERY closure and inner builder of `buildExpansiomTile`/`_buildMultiLineItem`/
   `_lineTextWidget`/`readerLineMarks`/`_readerLineContext` and list which state field it reads; the inner `BlocBuilder<SettingsBloc>` and
   `LayoutBuilder` run again later with the OLD captured state: is any exempt field read there (e.g. a settings change that turns anchors on, after
   shownCommentators changed)? Same for the plugin menu entries, copy with header, drag of selected text, error report, "copy as".
4. Selected item + `activeCommentators`: choose a commentator with the card open, continuous mode with several selected lines, a neighbour's joins;
   removing the last commentator closes the card; the card of an item that was selected AFTER the change.
5. The menu now reads the live state: after the tab's book was replaced / the bloc closed / state is Loading; selected text + `itemState` of another
   content version.
6. Second window, theme change, search highlight, deep link highlight, personal notes, plugin highlight on a kept line.
7. Cost: `removeWhere` with `bodyAnchorLinksAt` for every cached item on a line with hundreds of links (Gemara) — under 1 ms?
Fix small things yourself (own commit); anything that shows a worse result → NOT READY with the case. Result prbody/btn-reader2-qa: VERDICT, final
BODY.md (Hebrew, plain, final numbers), branch SHA.

24.12 14:05: the weak profile was wrong until now → read section 11 of notes/btn.md, merge perf/action-probe-btn (>= 68c650bb3) and measure weak again, before and after.
