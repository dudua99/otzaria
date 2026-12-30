claim: linkroute8507 at 2026-12-30T20:08:39Z by worker 99-U8
instructions: FIX.md + notes/pal30.md section linkroute8507
plan: app branch feat/link-report-origin-8507 + website.patch
heartbeat: 2026-12-30T20:21:56Z
wip: wip/fix-linkroute8507 1c67bc6aa (app: failing tests only)
done so far:
- rule proven from SeforimLibrary ecc36f15a: stored types EIN_MISHPAT MESORAT_HASHAS QUOTATION MISHNAH_IN_TALMUD SUPER_COMMENTARY + named Sefaria types are written only from Sefaria's CSV; COMMENTARY/REFERENCE/RELATED/OTHER/TARGUM/MIDRASH/FOOTNOTES/LINKER/SOURCE can be ours -> Otzaria
- website: branch feat/link-report-origin-8507 local (linkBelongsToSefaria in link-target.js, new fixture case wrong_target_sefaria_link, link-route.test.mjs 34/34)
next: app fix (targetBook.sourceFolder from resolveLinkTargetSourceFolder in error_report_dialog.dart + contract _keys), suites, website.patch, prbody
heartbeat: 2026-12-30T20:36:18Z
done so far: app branch feat/link-report-origin-8507 @ 61ff49f08 pushed; website patch ready (base c30372d7c); related app suites branch done (+1938 -3), dev running (/tmp/claude-0/runrel.sh)
next: compare suites, write prbody/linkroute8507-fix (BODY-app.md, BODY-website.md, website.patch, VERDICT.md)
done: prbody/linkroute8507-fix 78ef6539784bf02729677a8214d398c486c0d4fa (2026-12-30T20:47:10Z); app feat/link-report-origin-8507 @ 61ff49f08
