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
