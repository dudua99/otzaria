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
- html: 209f50262 html_css.dart (HtmlBlockStyle, htmlCssDirection, htmlCssTextAlign, htmlContentColor, htmlDecorationColorToken, htmlUnderlineKindOf, htmlCssContentColor, isHtmlBoldDeclaration), 8f0b5642a html_charset.dart (decodeHtmlBytes); html 1699->1494 (rest = one recursive walk, stays)
- full suite: fork Actions run 52601846166 on tmp/split29e2-suite-1798574292 (dev 26b643ca2 vs branch 8f0b5642a, 5 shards); read with gh api repos/dudua99/otzaria/actions/runs/52601846166/jobs + logs
next: proofs 1 (split_check + rename map), 2 (name counts), 3 analyze/ui_lint, 5 Xvfb, 6; TABLE.tsv; VERDICT; prbody/split29e2-fix
heartbeat: 2026-12-29T19:58:45Z
heartbeat: 2026-12-29T20:04:13Z proofs 1,2,3,6 done (split_check residual = formatter rewraps only; name counts equal; analyze/format/ui_lint clean; imports subset). waiting: suite run 52601846166, smoke run 52602726218 (tmp/split29e2-smoke-1798574590, bookworm+xvfb, dev vs branch). TABLE draft in /tmp only
done: prbody/split29e2-fix 508cd48; branch refactor/split-e-2912 @ 68be2b56f (2026-12-29T20:28:20Z)
