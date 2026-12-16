claim fix-libupd2 (worker 00-C), started 2026-12-16T16:20Z
instructions: WORKER.md + FIX.md + notes/libupd2.md (continue feat/library-update-fewer-requests-libupd @ 778046b94)
wip: wip/libupd2 (pushed with this heartbeat)
done so far:
- map: repeat check API calls = catalog 1 (releases/latest) + dictionary 1 + biographies 1; semantic: 0 on repeat (locator only when installed vectors != library version; catalog json from raw.githubusercontent); Talmud Bavli: not in the check phase (empty-library install / package import only); connectivity probe isUpdateSourceReachable only after a failure; attached libs (zmanenu) use github.com download URLs.
- fix written: tryLatestStableTagViaRedirect helper (latest_release_redirect.dart); biographies: installed tag == redirect tag -> no API; catalog: redirect tag + static version.txt URL -> no API if version <= current; dictionary: confirmation file <data root>/library_release_cache/lexical_release.json (tag+marker, 24h) + redirect.
- test: test/library_update/companion_release_redirect_test.dart
- env: flutter 3.50.1 (dev requires it), rustup toolchain 1.99.0, apt libgtk-3-dev needed for native assets in flutter test
next: run new test; commit test then fix; base fail proof; suites test/library_update test/search test/tools test/external_catalog branch vs base; analyze/format/ui_lint; merge-tree; BODY/VERDICT
