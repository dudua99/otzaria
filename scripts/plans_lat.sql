explain query plan SELECT b.title, l.lineIndex, l.heRef FROM line_alt_toc lat JOIN line l ON lat.lineId = l.id JOIN book b ON l.bookId = b.id WHERE lat.structureId = 342 AND lat.altTocEntryId = 38607 ORDER BY b.title, l.lineIndex;
explain query plan SELECT lat.altTocEntryId FROM line_alt_toc lat JOIN line l ON lat.lineId = l.id JOIN book b ON l.bookId = b.id WHERE b.title = 'אשל אברהם על שולחן ערוך אורח חיים' AND l.lineIndex = 208 AND lat.structureId = 342 LIMIT 1;
explain query plan SELECT l.lineIndex, e.id FROM line l JOIN line_alt_toc a ON a.lineId = l.id JOIN alt_toc_entry e ON e.id = a.altTocEntryId AND e.structureId = a.structureId WHERE l.bookId = 3814 AND e.structureId = 342 AND l.lineIndex IN (1,2,208);
explain query plan DELETE FROM line_alt_toc WHERE structureId = 342;
explain query plan SELECT * FROM tocEntry WHERE textId = 5;
