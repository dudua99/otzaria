-- Query shapes that touch tocText / tocEntry.textId (otzaria TocTextQueries.sq, SeforimLibrary TocTextQueries.sq/TocQueries.sq, FK child lookups).
explain query plan SELECT * FROM tocText WHERE text = 'x' LIMIT 1;
explain query plan SELECT id FROM tocText WHERE text = 'x' LIMIT 1;
explain query plan SELECT * FROM tocText ORDER BY text;
explain query plan INSERT OR IGNORE INTO tocText (text) VALUES ('zz');
explain query plan SELECT * FROM tocEntry WHERE textId = 5;
explain query plan SELECT t.id, tt.text FROM tocEntry t JOIN tocText tt ON t.textId = tt.id WHERE t.bookId = 100;
explain query plan DELETE FROM tocText WHERE id NOT IN (SELECT textId FROM tocEntry) AND id NOT IN (SELECT textId FROM alt_toc_entry);
