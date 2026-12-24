# p24-reader — text reader: opening a book, scrolling, commentary panel (rules: notes/round24.md)
Area: lib/text_book/** (bloc 4,350 lines, screen 3,989), lib/book_common/**. Actions to measure on a long book with many commentators (e.g. Genesis with Rashi/Ramban, Shulchan Arukh Orach Chaim, a Gemara tractate):
1. open a book: bloc states emitted, statements sent to the DB, full rebuilds of the screen until the first text and until settled; any query that runs twice; work awaited one after another that is independent.
2. scroll 20 screens: states emitted by the bloc per visible-range change, which widgets outside the list rebuild, work per paragraph (regex/HTML parsing repeated for the same line).
3. move the selected line by keyboard ×20 with the commentary panel open: queries and rebuilds of commentators whose links did not change.
4. switch between two open book tabs and back: what is recomputed though nothing changed.
Already done (don't repeat): #7899 (segments cache), #7795 (fixed page reader, page shape), perf1–3 (in-book search rows, reader selection, TOC rows).
