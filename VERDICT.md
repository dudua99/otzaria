SCOUT DONE
No branch pushed: no candidate reaches the round24 bar (≥20% of the measured action) without changing the engine package or adding a cache. Base upstream/dev 136465554, Linux, flutter 3.50.1, otzaria_search_engine 7.6.2 (built by the package hook).

## 1. What happens from Enter to the first result (code, upstream/dev)
- SearchRepository → `TantivyDataProvider.engineForSearch(request)` (lib/search/search_repository.dart:52).
- Engine not open yet → `_initAll` (tantivy_data_provider.dart:323), strictly sequential:
  `lineSources` (LibraryLineSource.ensureHostSqlite + configure(seforim.db) + user_books + attached sources) → `compatibility` (checkIndexCompatibility) → `openIndex` (SearchEngine.newInstance) → `indexedBooks` (getIndexedFilePaths). All four are FFI calls; Rust runs them off the UI isolate (FRB async).
- Dictionaries are lazy and per need (fd5b3f672, 5c906c310, ypl): fuzzy → `prepareMagicDictionary` (lexical.db) only; exact/advanced with "תרגום ארמי"/"ראשי תיבות" → `prepareSearchLexicons` only; any other request → no dictionary at all. A wrapped `/…/` regex skips both.
- Already warmed after launch: `_runDeferredBookOrderWarmUp` (main.dart:997) opens the engine and builds the catalogue order right after the main window is revealed (≤20 s). So the 489 ms "first load" is paid in the background unless the user searches in the first second(s).

## 2. Measurements (local probe, never committed; median of 7 fresh processes)
Synthetic index of 3,000 books × 400 lines × 12 random Hebrew words (271 MB on disk), real bundled lexicons (assets/dictionary.json 742 KB, assets/search_acronyms.json 908 KB):
| phase | median | note |
|---|---|---|
| first FFI call in the process | 8.8 ms | (measured separately, 5 runs) |
| lineSources: ensureHostSqlite (registerHostSqlite) | 27 ms (19–31) | without seforim.db configure |
| compatibility | 2.7 ms | |
| openIndex | 6.1 ms | |
| indexedBooks (3,000 paths) | 10.3 ms | |
| prepareSearchLexicons (Rust, off UI) | 77 ms | only for "תרגום ארמי"/"ראשי תיבות" |
| installSearchLexicons | 2.1 ms | |
| warmBookOrder | 4.3 ms | already done at launch |
The magic dictionary (lexical.db) could not be measured: its download goes through api.github.com, blocked here.

## 3. Candidates
| candidate | gain | verdict |
|---|---|---|
| run lineSources in parallel with compatibility→openIndex | ≤ 9 ms of ~55 ms here (16%); with a real multi-GB index open is longer but lineSources is the same, so the share falls; also needs proof that newInstance never touches SQLite before registerHostSqlite (engine internals) | rejected (<20%, engine-contract risk) |
| warm the lexicons / magic dictionary in the background after launch | 77 ms (+ lexical.db) off the first lexicon/fuzzy search | rejected: ypl made them lazy on purpose (fd5b3f672 "הכנת מילונים לפי דרישה"); loading what most sessions never use costs memory |
| keep prepared lexicons across engine reopen (reopenIndex after indexing / library refresh) | 77 ms on the first lexicon search after each reopen | rejected: a new cache across engine generations (invalidation = engine generation; round24 says prefer deleting work) and `installSearchLexicons` consumes the prepared object — needs an engine API change |
| double load per window/tab | none found: one TantivyDataProvider per process, gates per engine generation (Expando) | — |
| parsing on the UI isolate | none: JSON parsing of the lexicons is in Rust (prepareSearchLexicons via FRB) | — |

## engine (Otzaria/otzaria_search_engine)
- `registerHostSqlite` is the biggest step of opening (≈27 ms of ≈55 ms here, more than open + compatibility + book list together). If it does work that can be deferred to the first SQLite read (line text / lexical.db), the first exact search would not wait for it.
- `prepareSearchLexicons` takes ≈77 ms for 1.6 MB of JSON on every engine generation; a prepared object that can be installed into a new engine without re-parsing would remove the repeat after reopenIndex.

## Reproduce
Probe = a flutter test that (build mode) indexes the synthetic books with `SearchEngine.addTextBook(textStorage: TextStorage.inIndex)` and (measure mode) times, in a fresh process: `LibraryLineSource.ensureHostSqlite()`, `checkIndexCompatibility`, `SearchEngine.newInstance`, `getIndexedFilePaths`, `prepareSearchLexicons` with the two asset files, `installSearchLexicons`, `warmBookOrder`. `apt-get install libgtk-3-dev` is needed for the native-assets build.
