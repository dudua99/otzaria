2026-12-16T15:38:06Z worker 00-D: claim fix-libupd
instructions: WORKER.md + FIX.md + notes/libupd.md
wip: wip/fix-libupd (not yet)
next: setup flutter, map update-check requests on upstream/dev
2026-12-16T15:43:56Z heartbeat
wip: wip/fix-libupd (not yet pushed)
instructions: WORKER.md + FIX.md + notes/libupd.md
done so far:
- map: check = LibraryUpdateDiscovery.discover (package otzaria_library_updater @1ad7567): GET api.github.com/repos/Otzaria/SeforimLibrary/releases?per_page=100&page=N (all pages) + fetchManifest for EVERY delta manifest of EVERY eligible release (github.com release download, sequential) + resolveSplitAsset; companions: catalog/dictionary/biographies releases/latest each; reachability probe only on failure
next: app-side CachedGithubLibraryReleaseClient (subclass): ETag/If-None-Match on /releases pages + disk cache of manifests keyed by asset id|updated_at|size|digest; counting fake-GitHub test before/after
2026-12-16T15:52:04Z heartbeat
wip: wip/fix-libupd 69c837e96 (test c37de0ff3 + fix)
done so far:
- CachedLibraryReleaseClient + wiring in app_scope_providers; 6/6 new tests pass
- measured (fake GitHub, MockClient): stock 40 releases = 41 req per check every time; cached: 41 first, then 1 conditional (304) and 0 manifests
- env: needs apt libgtk-3-dev for flutter test (super_native_extensions native asset)
next: flutter test -j 1 test/library_update on branch + base worktree (/tmp/base); analyze/format/ui_lint; merge-tree vs open PRs; write prbody/libupd-fix
