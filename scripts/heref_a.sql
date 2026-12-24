-- A: line as released; B: heRef without the leading "<book title> " (the reader would prepend book.title).
ATTACH 'file:/tmp/w/seforim.db?mode=ro' AS src;
PRAGMA page_size=16384;
CREATE TABLE line (id INTEGER PRIMARY KEY NOT NULL, bookId INTEGER NOT NULL, lineIndex INTEGER NOT NULL, heRef TEXT, tocEntryId INTEGER, charCount INTEGER NOT NULL DEFAULT 0);
INSERT INTO line SELECT id,bookId,lineIndex,heRef,tocEntryId,charCount FROM src.line ORDER BY id;
