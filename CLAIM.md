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
next: text_encoding stays 1030 (legacy scoring shares _Window/_quality/_minLegacyScore with the rest: one subject); more of html_to_otzaria.dart; rtf/odt/epub not started; then proofs 2,4,5,6, TABLE.tsv, VERDICT
