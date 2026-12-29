claim: fix-split29e by worker U1 (started 2026-12-29T17:18Z)
instructions: WORKER.md + notes/round29.md (split29 rules) + scripts/split_check.py (cloud-notes)
wip: wip/fix-split29e = refactor/split-e-2912 5866f01917
done so far (text_encoding.dart 1377 -> 1030, 3 commits, one per new file):
- legacy_codepages.dart (127): decodeCodepageByte (re-exported from text_encoding.dart with show), _mapLegacyByte->mapLegacyByte, _decodeLegacy->decodeLegacyRange, the 4 code-page tables
- text_plausibility.dart (92): _RuneClass->RuneClass, _classifyRune->classifyRune, _Plausibility->TextPlausibility
- utf8_scan.dart (138): _utf8ProbeRunes->utf8ProbeRunes (const moved with its doc), _Utf8Scan->Utf8Scan, _scanUtf8->scanUtf8
- split_check: MISSING 63 / ADDED 63, all exactly these renames (checked by script), names 70->70; analyze clean, format clean, ui_lint --check 0
- 78 related test files -j3: branch 1528 pass/42 skip/2 fail, dev 1529/42/1; common fail file_sync_document_formats_test (both); extra branch fail plain_text_book_off_main_isolate_test is a timing flake (alone 3/3 pass; under load dev 1/5 fail, branch 0/5)
heartbeat: 2026-12-29T17:33:29Z
- html_image_resolver.dart (166): _HtmlImageResolver->HtmlImageResolver, _ResolvedImage->ResolvedImage, with _embeddableImageMimes/_dataUriPattern/_base64Whitespace/_schemePattern; html_to_otzaria.dart 1860->1699; split_check 93/93 renames only; related tests now identical to dev (1529/42/1)
withdrawn-interrupted (same worker resumed at 2026-12-29T17:34:38Z): 2026-12-29T17:34:10Z run time limit of worker U1 (about 3 h); code state is clean and pushed, every commit self-contained (analyze clean, related tests = dev)
proof 2 done for the 4 commits: proof2_name_counts.tsv (old name on dev vs new name on HEAD, lib+test, import/export lines excluded): all equal; decodeCodepageByte +1 = the "show decodeCodepageByte;" continuation line of the new export in text_encoding.dart
TABLE.draft.tsv: rows of the 4 commits so far
next:
1. html_to_otzaria.dart (1699): the rest is mutually recursive private block/inline rendering (_processBlockChildren/_processBlockElement/_renderInline*/_emit/_BlockStyle/_processList/tables). Candidates with few cross refs: _BlockStyle + css helpers (_cssDirection/_cssTextAlign/_rootStyle/_parseStyleAttribute), list handling (_processList), tables; decide real file + renames vs part (rule 3)
2. rtf_to_otzaria.dart 1305, odt_to_otzaria.dart 1274, epub_to_otzaria.dart 1133: not started (rtf: _RtfParser class with _RtfState: maybe part for parser methods sharing state; the control-word tables/_Destination/_charsetCodepages can be a real file)
3. re-run scripts/split_check.py upstream/dev HEAD (expect only listed renames; verify with a rename-map script as in this claim history)
4. proof 4: full flutter test branch vs upstream/dev in shards (3040 test files), proof 5: Xvfb start log, proof 6: main.dart import path; TABLE.tsv + VERDICT + prbody/split29e-fix
heartbeat: 2026-12-29T17:34:38Z resumed by U1 (same run); working on rtf_to_otzaria.dart tables
heartbeat: 2026-12-29T17:39:17Z rtf: rtf_tables.dart (part, extension _RtfTables on _RtfParser + _RtfCellDef/_RtfCell/_RtfRow) and rtf_embedded_units.dart (part, extension _RtfEmbeddedUnits: _emitFootnote/_emitTextBox/_emitPicture); no renames, split_check only part/extension headers; rtf 1305->1093; related tests = dev; wip 3ca0ce70bf
