claim fix-libupd2 (worker 00-C), started 2026-12-16T16:20Z
instructions: WORKER.md + FIX.md + notes/libupd2.md (continue feat/library-update-fewer-requests-libupd @ 778046b94)
wip: wip/libupd2c cdca88353 (commits: 942f702ec test, cdca88353 fix on top of 778046b94)
done so far:
- map: repeat check API calls = catalog 1 (releases/latest) + dictionary 1 + biographies 1; semantic: 0 on repeat (locator only when installed vectors != library version; catalog json from raw.githubusercontent); Talmud Bavli: not in the check phase (empty-library install / package import only); connectivity probe isUpdateSourceReachable only after a failure; attached libs (zmanenu) use github.com download URLs.
- fix written: tryLatestStableTagViaRedirect helper (latest_release_redirect.dart); biographies: installed tag == redirect tag -> no API; catalog: redirect tag + static version.txt URL -> no API if version <= current; dictionary: confirmation file <data root>/library_release_cache/lexical_release.json (tag+marker, 24h) + redirect.
- test: test/library_update/companion_release_redirect_test.dart
- env: flutter 3.50.1 (dev requires it), rustup toolchain 1.99.0, apt libgtk-3-dev needed for native assets in flutter test
next: suites branch vs base 778046b94 (~/suite.sh: flutter test -j 1 test/library_update test/app_scope test/update test/search/magic_dictionary_downloader_test.dart test/tools/biographies_downloader_test.dart test/external_catalog test/empty_library); push to feat/library-update-fewer-requests-libupd; BODY/VERDICT
- verified: new test 9/9 on fix, 4 pass/5 fail without the lib change (before = 3 API calls per repeat check, after 0); cancel regression found+fixed (abort rethrown from tryLatestStableTagViaRedirect); merge-tree vs dev clean, no open PR touches the files; format/analyze/ui_lint clean
done: prbody/libupd2-fix 2338b5bf10f545572638f939fe077afcb20a6fcf (feat/library-update-fewer-requests-libupd @ 46e05e23a) 2026-12-16T16:54:05Z
