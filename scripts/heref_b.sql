-- A: line as released; B: heRef without the leading "<book title> " (the reader would prepend book.title).
ATTACH 'file:/tmp/w/seforim.db?mode=ro' AS src;
PRAGMA page_size=16384;
CREATE TABLE line (id INTEGER PRIMARY KEY NOT NULL, bookId INTEGER NOT NULL, lineIndex INTEGER NOT NULL, heRef TEXT, tocEntryId INTEGER, charCount INTEGER NOT NULL DEFAULT 0);
INSERT INTO line SELECT l.id,l.bookId,l.lineIndex, CASE WHEN substr(l.heRef,1,length(b.title)+1)=b.title||' ' THEN substr(l.heRef,length(b.title)+2) ELSE l.heRef END, l.tocEntryId,l.charCount FROM src.line l JOIN src.book b ON b.id=l.bookId ORDER BY l.id;
