# lib7315r — interplay of the #7315 narrowing with #225 and #6029 (code reading, upstream otzaria 616a2ab9)

## 4a. #225 (ForDB `book_base_texts.csv` → `book_base_text` for non-Sefaria books)
- Today the file declares exactly two rows (ForDB `fordb-sha256-d6a67aca…`, otzaria-library 45bef9c):
  `חוות דעת ביאורים` → `שולחן ערוך, יורה דעה`, `חוות דעת חדושים` → `שולחן ערוך, יורה דעה` (books 7919 / 5966 in v43).
- What `baseProvenance` their links get: **0**. These books and their links come from the Otzaria library
  (`:otzariasqlite:appendOtzariaLinks` → `DatabaseGenerator.processLinksForBook`, Generator.kt ~2442, and the
  dibbur-hamatchil links ~2253). Both write through `IdAllocatorBindings.insertLinkStable`, which calls
  `SeforimRepository.insertLinkWithId` without `baseProvenance`, so the default 0 is stored.
  `computeBaseProvenance` (the only source of 2) runs only in `SefariaLinksImporter` during `generateSefariaSqlite`,
  from `BookMeta.sefariaDeclaredBaseTextBookIds` (Sefaria `base_text_titles` after `base_text_corrections.tsv`).
  `applyBookBaseTexts` (#225) writes only `book_base_text` rows, in `seedAllMetadata`, long after the links exist;
  no stage recomputes `baseProvenance` from `book_base_text` (the only `UPDATE link SET baseProvenance` in the
  generator is the narrowing itself).
- Does the narrowing touch them now that they are Seifim candidates? **No.** `narrowDeclaredBasesToSeif` iterates every
  `Seifim` structure, but `readDeclaredBaseLinks` selects only `baseProvenance = 2` COMMENTARY links from a
  `שולחן ערוך%` book; for 5966/7919 that list is empty and the book is skipped (`if (links.isEmpty()) continue`).
- Should it? **No.** The app (`declaredSectionSourceForLine`, #6296) only reads provenance-2 links, so a book with no
  provenance-2 link has nothing ambiguous to narrow; lowering 0→0 would be a no-op. Giving these books provenance 2
  would be a separate change (#225 deliberately did not), not part of #7315.
- Test added: `a book whose base is declared only in ForDB keeps its links as they are` (fa5f5523).

## 4b. #6029 (f26a2187, `base_text_corrections.tsv`)
Six books: Chidushei Agadot on Keritot (Chullin → Keritot), Pardes Yosef (+Exodus, +Leviticus), Malbim on Leviticus
(+Sifra), Turei Zahav on Shulchan Arukh, Choshen Mishpat (+Tur), Mechokekei Yehudah; Yahel Ohr and ; Karnei Ohr
(+Ibn Ezra on Exodus, +Ibn Ezra HaKatzar on Exodus).
- Only one is a Shulchan Aruch commentary: **ט"ז חו"מ (book 3842)**, which GAINS the Tur. Its Shulchan Aruch base is
  unchanged. The Tur links become provenance 2, but the narrowing reads only links whose base book title starts with
  `שולחן ערוך`, and groups per (commentary line, base book): a Tur link neither makes a line ambiguous nor is lowered.
  Test added: `a declared Tur base beside the Shulchan Aruch is left as it is` (fa5f5523).
- Indirect effect to check in the build: `readLinkedSeifimCandidateSnapshots` now also counts the Tur links in
  `declaredBaseLinkCount` (gate `linkRows.size * 2 < declaredBaseLinkCount`), so 3842's Seifim structure must still
  pass the gate; 3842 had 187 lowered links in v43.
- The other five are not Shulchan Aruch commentaries: no Seifim structure and no `שולחן ערוך` base, so the narrowing
  never reads them, whether they lost (Chullin) or gained a base.
- A book that loses or gains a declared base is handled by construction: corrections are applied when the schema is
  read, before `computeBaseProvenance`, so the narrowing (which runs last) only sees the corrected provenance.

## 4c. Order of phases
- `synthesizeSeifimAltToc` `mustRunAfter` `seedAllMetadata` (root build.gradle.kts), and `seedAllMetadata` is where
  `applyBookBaseTexts` writes the ForDB declarations. It also runs after appendOtzaria, generateHavroutaLinks,
  renameCategories, seedGenerations, seedBookNotices and buildLineNoteIndex.
- The narrowing is called inside `SynthesizeSeifimAltTocPostProcess.main` right after `synthesizeSeifimAltTocs(...)`
  returns, on the same connection, so the Seifim leaves it reads (`alt_toc_entry`, `line_alt_toc`) are the ones just
  written, including those of the ForDB-declared books.
- No later stage writes provenance-2 links (generateLinkerLinks, buildDibburAnchors etc. use `insertLinksBatch`
  with the default provenance or only touch anchors).
