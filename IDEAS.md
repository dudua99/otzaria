# size-index — all ideas, with numbers (full v44, 8,068,680 lines; SeforimSearchEngine 50fedd9)

On disk = `du -sm` of the index folder (tantivy + FM sidecar). Components = tantivy `space_usage` (scripts/spaceuse_main.rs).

## The indexes measured
| index | docs | on disk | segments | build (4 cores) | peak RSS |
|---|---|---|---|---|---|
| present: release prebuilt (otzaria_search_engine 7.6.2) | 8,068,680 + 7 small segs | 2,554 MB | 8 | – | – |
| new, Otzaria layout (`--keep-marks --text-parts`, the #8018 P0 choice) | 8,068,680 | **1,805 MB** | 1 | 5.9 min | 1,006 MB |
| new, defaults (no marks, notes as their own rows) | 8,372,653 | 1,753 MB | 1 | 5.4 min | 954 MB |
| new, Otzaria layout without positions | 8,068,680 | 829 MB | 1 | 6.2 min | 826 MB |
Download, zstd -19 --long=31 (tar): present archive 2,092 MB; new Otzaria layout **1,488 MB**.

## Components, new index (Otzaria layout)
| component | MB | % |
|---|---|---|
| positions (text) | 825.9 | 45.8 |
| postings text | 830.6 | 46.0 |
| postings + termdict line_id (per-line delete/lookup term) | 56.6 | 3.1 |
| termdict text | 34.2 | 1.9 |
| FM sidecar (.fmi: leading-* and fuzzy) | 64.9 | 3.6 |
| fast fields (line_id 17.0, line_last 9.7, section_id 9.4, line_flags 2.0, book_id 1.0, …) | 39.7 | 2.2 |
| docstore | 32.5 | 1.8 |
| fieldnorms | 8.1 | 0.4 |

## Ideas (saved disk / download | speed | quality | who changes | verdict)
| idea | saved | speed (weak/normal) | quality | who | verdict |
|---|---|---|---|---|---|
| No positions | −976 MB disk (−54%) | proximity / phrase checked on the text by the locator: more DB reads per query | relevance order for phrase, proximity and multi-word fuzzy needs positions (otzaria/README.md, `sortBy`) → order changes | engine option, already exists | **rejected: quality** |
| keepMarks as a side field instead of marked terms | marks + text parts together cost only +52 MB (+3%: termdict +11, positions +27, postings +9, FM +18) | – | – | engine/ (format) | not worth it; also format change (forbidden, CONTRIBUTING.md) |
| line_id not as an indexed term | −56.6 MB (−3.1%) | per-line update / scope lookup would need another path | – | engine/ (format), KleiKodesh | number only: a capability (`delete`, `scope_of_in`), format change forbidden |
| fieldnorms off | −8 MB | – | BM25 relevance uses them | engine/ | rejected: quality |
| docstore block size / compressor | at most −32 MB (all of it) | – | – | engine/ | not worth it (1.8%) |
| narrower fast fields | ≤ −40 MB total, columnar already bit-packs | – | – | tantivy | not worth it |
| one final merge | already 1 segment | – | – | – | done by the build |
| read text from the DB instead of storing it | already so (store = 32.5 MB, no text) | – | – | – | done |
| better download compression | 1,488 MB at -19 --long (vs 2,092 today) | unpack ~same | none | SeforimLibrary workflow | a fact for the distributed index, no change needed now |

## Present engine (otzaria_search_engine 7.6.2): nothing is free
| part | MB | why it stays |
|---|---|---|
| postings / positions text | 852 / 829 | the index itself |
| store textStored + textVocalizedStored + reference | 366 | read by the present engine (snippets) |
| fast chunkKey + lineHash + lineCheck | 157 | read by its semantic code (`semantic_plan.rs`, `semantic_corpus.rs`, `semantic_index_builder.rs`) |
| topics facet | 59 + 14 | filters |
| 8 segments (unmerged) | – | a schema or merge change makes every user rebuild; the new engine replaces it (#8018) |

## For the #8018 decision "קיבוץ טקסט זהה" (measure a hash column)
A u64 hash fast column over all lines costs **64.5 MB** (measured: `lineHash` in the present v44 index, 8.07 M lines; random 64-bit values do not bit-pack). On the new index that is +3.6% (1,805 → ~1,870 MB).
