# size-* — make the companion data smaller: library, search index, vectors, downloads (owner's order, 24.12)

The owner's words (24.12, translated): "In smart search, in parallel, send an agent to check how the companion repositories that Otzaria must have to work well (vectors, library and index) can be made more efficient and take less disk and less download, while the speed and the quality stay the same. Reducing the volume of the vectors, and the library too."

## Facts (v44-20261218123905, read by the coordinator)
| part | download | on the user's disk |
|---|---|---|
| library `seforim-schema7.db.zst` | 1,900 + 168 MB | 4,681 MB (page 16384, 299,646 pages, 2,169 free) |
| weekly patch v43→v44 | 27 MB | – |
| prebuilt search index `otzaria-library-index.tar.zst` (old engine) | 1,900 + 94 MB | about 2.8 GB |
| vectors, small model (qa491-windows, OXV) | 1,814 MB | about 2 GB |
| vectors, large model (daas-p256, OXV, v43) | 2,884 MB | ? |
| vectors, large model, keyed IVF (daas-p256-keyed, v44, the format of the next engine) | 2,586 + keys 125 MB | ? |
| embedding model daas-p256 / meivin | 140 / 40 MB | same |
| lexical-v2.db | 77 MB | same |
Downloads of v44 so far: library 1,787, prebuilt index only 39.

## ‼‼ QUALITY FIRST — above every other rule (owner, 24.12: "Emphasis: no matter what, do not harm the quality")
- Speed or size never pays for quality. If the result is worse in ANY way that a user can notice — a missing or different search hit, a different order, a lost or changed text, link, commentary, highlight, a blurred image, a flicker, an animation cut, a less exact number, a feature that works "almost always" — the change is REJECTED, however much time or space it saves.
- In doubt = rejected. Write it in the table as "rejected: quality" with what you saw.
- Proof is on you: equality is shown on real data (sections below), not argued. "The difference is small" is not an argument.
- The QA unit starts from this section: it looks for one case in which the result got worse. One case is enough for NOT READY.

**What it means for size:**
- Lossless savings come first: doubled indexes and tables, ids, frame overhead, a better compressed download. Every text, link, reference and note in the library must come out byte for byte the same (hash per table and per book, whole library).
- Search index: the same hits, order, counts and snippets. A single difference = rejected.
- Vectors: a coding with fewer bits is allowed ONLY if the smart search is at least as good as today by every measure: the labelled quality is not lower in any group of queries (not only on average), and the ranking is at least as close to the exact full-precision (fp32) ranking as the present 8-bit set is. "Inside the noise" is not enough: if one measure drops, reject it and keep the lossless part only. Dropping vectors, dimensions or lines is allowed only if no line that can be found today stops being found.
- If nothing lossy passes, the right answer is: "only the lossless part".

## Rules
- Same quality and same speed or better. "Same" is measured, on the weak profile too (one core at about 40%, 4 GB RAM): time of the user's queries, cold and warm, and peak memory.
- Other programs read the same files (Zayit, Kitvei HaKodesh): look for their readers before removing or renaming anything (KleiKodesh/pcinfogmach repositories, SeforimLibrary docs).
- Count all sides: disk, first download, weekly patches, time and CPU to unpack or convert on the device, build time on the build machine, and the one-time price for existing users (a new schema = every user downloads everything again).
- Old app versions must keep working or be refused cleanly, as the schema number already does.
- Work on partial clones; no PR, no comments, no workflow runs in Otzaria repositories, no publishing of releases. Another session of ours works on the TIME of the weekly pipeline (SeforimLibrary, LinkerToOtzaria, SefariaExport, otzaria-library): do not touch the workflows' order, only the content/format of the outputs.
- First a table of ALL ideas: saved MB on disk | saved MB of download | effect on speed (weak/normal) | effect on quality | effect on patches | who must change (repo) | one-time price | risk. Then implement those that need no decision: patch + tests, `PATCH-<repo>.diff` with the base SHA and a Hebrew BODY. For those that need a maintainer's decision: the numbers and one short clear question in `QUESTION.md` (Hebrew).
- Never measure on a small sample only. Final numbers on the full v44 files.
Result: `prbody/<K>-fix` with VERDICT.md, BODY.md, tables, scripts that reproduce the numbers.

## size-db — seforim.db (Otzaria/SeforimLibrary, default branch `otzaria`)
1. Exact breakdown: `sqlite3_analyzer` / `dbstat` per table and per index, MB and % (full table). For the biggest tables also per column (sum of lengths).
2. Candidates to check, not conclusions:
   - Indexes that repeat a PRIMARY KEY / UNIQUE prefix: idx_author_name, idx_pub_place_name, idx_pub_date_date, idx_source_name, idx_connection_type_name, idx_book_author_book, idx_book_topic_book, idx_book_pub_date_book, idx_book_pub_place_book, idx_default_commentator_book, idx_default_targum_book, idx_category_closure_ancestor, idx_alt_toc_structure_book, idx_book_version_book. Dropping an index was already done once in a patch (idx_link_type, 29.9) without a new schema: see how.
   - The six indexes of `link` and those of link_coverage / link_range / link_anchor: which query of the app (and of other readers) uses each; can one be a prefix of another.
   - Tables with a compound PRIMARY KEY and a rowid hold every row twice: link_anchor, link_coverage, link_range, line_alt_toc, book_acronym, category_closure… → WITHOUT ROWID.
   - `line_toc` against `line.tocEntryId`; `targetLineIndex` / `targetBookOrderIndex` in `link`; `line.heRef` as full text in every line; `link.id`.
   - `line_content`: compressed line by line with a dictionary. Bytes of zstd frame overhead per line × number of lines (magicless format, no content size/checksum/dict id), a better trained or larger dictionary, one dictionary per kind of book, level; reading speed of one screen (30 lines) and of a whole book on `weak`.
   - sqlite_stat4 size; page size 8192/32768; order of rows for better compression of the download.
   - The download itself: zstd level / `--long` window (memory needed to unpack on a weak device!), with the SHA of the unpacked file unchanged → a saving without any change for users.
3. Compare results: every query kind of the app (list them from lib/data and lib/migration of otzaria) returns the same rows, and its time.

## size-vectors — the vectors (Otzaria/SeforimSemanticSearch: engine and format; SeforimLibrary: the build; otzaria-semantic-search: the present engine)
‼ Timing: the keyed IVF format of the next engine is still off for users (`LIBRARY_VECTORS_KEYED`). A smaller format chosen NOW costs users nothing; later it is a second download of 2.6 GB.
1. Read docs/DESIGN.md, docs/REQUIREMENTS.md (binding) and docs/ of SeforimSemanticSearch, the notes on why 8 bits and 4,096 clusters / 64 probes were chosen, and what was already measured and rejected. Breakdown of the file: codes, ids, centroids, keys.
2. Candidates: 8 → 6 → 4 bits per number with the rotation (OPQ/ITQ) and residual coding; RaBitQ with several bits (FAISS 1.16.1 is what they build with: `IndexIVFRaBitQ`); 4-bit first pass + exact re-scoring of the best few hundred from a compact second layer; ids from 8 bytes to sorted-delta / Elias-Fano; vectors that no line uses or that are nearly equal; fewer dimensions if the model is trained for it; entropy coding of the codes for the download only.
3. Quality: use the labelled queries and the gates of the project (QUALITY_RESULTS.json, full_library_gates.json, validation.json) and also recall@10/@50 against an exact search over the present 8-bit vectors for ≥ 500 real queries (search terms of the library: headings, quotations; no user data). A candidate passes only under the strict rule of QUALITY FIRST above.
4. Speed on `weak`: one query, cold and warm, whole library and limited to one book; RAM. Fewer bytes to scan should be FASTER: say how much.
5. Weekly deltas: size before/after; can an existing 8-bit base be converted on the build machine without computing embeddings again.

## size-index — the search index (Otzaria/SeforimSearchEngine: the next engine; otzaria_search_engine: the present one, only if a change is free)
‼ Same timing point: #8018 says what must be decided "before the first index that is distributed".
1. Build the new engine's index on the full v44 (`otzaria/` package, `engine/` build). Size per component: terms, postings, positions, position offsets, stored fields, fast fields, field norms, deletes; number of segments. The same for the present 2.8 GB index.
2. Candidates: fields stored but not read; positions coding; fast field width; field norms where the ranking does not use them; one final merge; docstore block size and compressor; the marks (`keepMarks`) as a small side field instead of a second set of terms; reading text from the DB instead of storing it.
3. The same hits, in the same order, with the same snippets, for ≥ 300 queries of all modes; times cold/warm on `weak`.
Items that are already on Y-PLONI's list in #8018: only numbers, no code.

## size-download — the whole way from "install" to "ready", on a weak computer
1. Table of a first installation: every file, MB, seconds on a 10 Mbit/s line, CPU seconds on `weak` to unpack/check/convert, peak disk (is there a moment with both the archive and the unpacked file?), peak memory, what happens after a cut in the middle.
2. Only 39 of 1,787 downloaded the ready-made index: who builds it on the device, how many CPU minutes on `weak`, and is there a case (few cores, battery, economy mode) in which offering the ready-made index is better. Look at the history of this decision first (`git log`, issues) — do not reopen a decision of the maintainers, bring numbers.
3. Weekly update: the same table; hash checks that read whole files again (4.7 GB on an old hard disk), conversions after the patch, work that is repeated for each companion file.
4. Improvements in the app (lib/library_update, lib/empty_library, lib/migration): streaming unpack while downloading, one read instead of two, no second copy. Rules of notes/btn.md for the code.

## Facts found by the coordinator (24.12, whole v44, read-only) — for size-db
- `line`: 8,068,680 rows. `heRef` = 302.2 MB of text. In **3,525,270 rows (144.6 MB)** heRef is only "<book title> <lineIndex+1>" (in 51 books, 59,725 rows, with another spelling of the title). There is NO row in which heRef ends with a digit and is not the line number. So this text can be computed and does not have to be stored: NULL → the reader falls back to the heading path. Check every reader of heRef before that (otzaria: `heRefFromDbLine`, `_lineRef` in bookmark_from_tab.dart, search results, links, plugins, copy with source, refs in find-ref; also Kitvei HaKodesh/Zayit) and which program needs the number.
- The other 157 MB start with the title of the book (or its spelling) in every row: the same question.
