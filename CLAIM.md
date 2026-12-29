claim: fix-split29e2
time: 2026-12-29T19:38:37Z
worker: 99-U9
instructions: WORKER.md + notes/round29.md (split29 rules) + claim/fix-split29e history
wip: continue wip/fix-split29e (refactor/split-e-2912 3ca0ce70bf) -> wip/fix-split29e2
done so far (on top of split29e 3ca0ce70bf):
- f736c75a2 odt_style_model.dart (409): renames _OdtStyle->OdtStyle, _OdtFrameStyle->OdtFrameStyle, _Formatting->OdtFormatting, _OdtListLevel->OdtListLevel, _OdtContext->OdtContext
- 20ca1febc odt_package_resources.dart (283): _fileNamed->odtFileNamed, _decodeXml->decodeOdtXml, _extractStyles->extractOdtStyles, _extractFillImages->extractOdtFillImages, _extractListStyles->extractOdtListStyles, _extractNoteFormats->extractOdtNoteFormats, _extractImages->extractOdtImages; odt 1274->593
- analyze clean, test/utils/file 1427 pass/42 skip
next: epub_to_otzaria.dart map; then proofs (split_check, name counts, full suite shards, Xvfb, TABLE, VERDICT)
heartbeat: 2026-12-29T19:44:26Z
- epub: 7f? epub_package.dart (EpubArchiveFiles, decodeEpubBytes, normalizeEpubPath, epubDirOf, resolveEpubHref, epubElementsByLocal, findEpubOpfPath, EpubManifestItem, parseEpubManifest, parseEpubSpine), epub_image_resolver.dart (EpubImageResolver), e1319a9a9 epubAttr/hasEpubType -> epub_package.dart, 82bdecdde epub_toc.dart (EpubTocRef, parseEpubTocEntries); epub 1133->756
next: html_to_otzaria.dart 1699 (block style/css, lists, tables); then proofs
heartbeat: 2026-12-29T19:53:10Z
