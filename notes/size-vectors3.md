# size-vectors3 — the vectors stay compressed ON DISK, results bit-identical (24.12, owner asked for more methods)

Read prbody/size-vectors-fix and prbody/size-vectors2-fix (VERDICT + scripts) and SeforimSemanticSearch docs/REQUIREMENTS.md + docs/DESIGN.md first. Files: notes/size-vectors2.md
(release assets download by exact name). Do NOT repeat: smaller codes (part B), download-only packing.
**Idea nobody measured:** the list-wise residual that saves 9.5% of the download also saves DISK if it is never unpacked. Codes on disk 2,961 MB; A2 (median per list and dimension,
transposed) was 2,445 MB = -516 MB (6.6 bits a number). Ids 92.5 MB → 12.6-35 MB. Decode only the probed lists (64 of 4096 ≈ 46 MB a query) at search time.
The extension point is FAISS's own: a subclass of `InvertedLists` (get_codes / get_ids / release_codes / prefetch_lists, as OnDiskInvertedLists and BlockInvertedLists are), so the
IVF search, SQ8 scoring and the scores stay FAISS's. The installed file = the downloaded file: no unpacking, no second copy at install, the download gets the same 9.5%.
Measure on the REAL v44 keyed base:
1. **Codecs per block**, blocks of 64/128/256/512 codes and whole lists (a filter on one book reads short runs in hundreds of lists → blocks matter): bytes saved AND decode
   MB/s on one core for: zstd levels 1/3/10 (it is Huffman only here), FSE/Huffman alone, bit packing with a width per (block, dimension) + exceptions (frame of reference / PFOR),
   rANS with SIMD (htscodecs rans32x16), pcodec, OpenZL if it builds. Ready libraries with a licence that fits first; own code only for the subtraction/transposition.
2. **Search time**, one thread and all cores, warm and cold (drop the page cache; also a disk limited to 100 MB/s = old hard disk, there fewer bytes should WIN), normal and weak
   (one core at 40%): 500 queries unfiltered, one book, 3 books, 2,000 books. Today vs best 2-3 codecs. Compare with the whole action (embedding the query takes how long on weak?):
   report ms added and % of the action. Decode the probed lists in parallel and score a list as soon as it is decoded; measure that too. Peak RAM.
3. **Ids**: as ordinals of keys.olk (24 bits or delta) inside the same block; and which part of keys.olk (123 MB) repeats the ids (both hold the 8-byte keys): what can be dropped.
4. **Everything that writes**: weekly delta merge, retrain (moves codes between lists, R9: few hundred MB of memory), hash checks: time and disk with the new blocks (re-encoding speed!).
5. Proof: decoded lists byte-identical for all 4096 lists; ids and scores of 2,000 queries (all filters) bit-identical to today.
Pass = disk ≥ 10% smaller, identical results, the smart-search action not slower than +5% on weak warm (cold not slower at all). If warm is slower, say exactly how much and show the
trade-off curve (block/codec): the owner decides. No PR, no comments. Result prbody/size-vectors3-fix (VERDICT, BODY in Hebrew, scripts, a prototype patch if it passes).
Save numbers to wip after every step.
