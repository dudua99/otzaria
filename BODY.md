# btn-plugins: PARTIAL scout (no PR)
btn-plugins — 99-U9, 25.12 ~00:00Z (about 25 minutes of work). No branch, no code change. Continue from: FILES.tsv (5 of 234 files read, 3 of them in full), and first unblock the environment (below).

## Why only partial: the cloud can't measure this area
- otzaria.org is blocked by the container's proxy (HTTP 403 connect_rejected). So: no plugin store, `download_bundled_plugins.sh` can't fetch the 3 bundled archives (assets/bundled_plugins is empty in the repo), `_otzariaSiteReturnsOk` is false → in a cloud build there is NO installed plugin, so there is nothing to open, no WebView, no bridge call, no plugin window. All 74 handler lines of lib/plugins (ACTIONS.tsv) belong to screens that need an installed plugin.
- The repo's own Linux installed-plugin probe (tool/perf_probe/INSTALLED_PLUGIN_LINUX.md, workflow installed_plugin_probe_linux.yml) uses five pinned "Store 2.13" files. Next unit: take those files from that workflow's artifact or fixture (they are SHA-pinned), or run with otzaria.org allowed. Otherwise measure on the owner's Windows PC.
- The probe setup also needs `apt-get update` before tool/perf_probe/setup_linux_probe_env.sh on a fresh container (packages not found otherwise) and `zstd` before fetch_real_library.sh. A fix for the tool: add both to the script.

## Lead F1 (Windows + Android, every launch): WebView prewarm while no plugin is opened
- lib/main.dart:824 `_runDeferredWebViewPrewarm` → WebViewEnvironmentHolder.prewarm (lib/plugins/view/webview_environment_holder.dart:223), after the window is shown, whenever `hasEnabledPlugin()` is true. The bundled plugins (word editor, kidush hachodesh, plugins directory: bundled_plugin_ids.dart) are installed by default, so on Windows that is almost every launch.
- Native (flutter_inappwebview fork 7db7001, windows/webview_environment/webview_environment_manager.cpp:124-215): a thread calls CreateCoreWebView2EnvironmentWithOptions. That starts the msedgewebview2 browser process tree, waits for the environment, then releases it. This is a full environment start, not just a DLL load.
- notes/btn.md §3.5: a warm-up "never from app launch", it must cost < 5 ms CPU on weak and keep < 1 MB, and it must not run in economy mode. On the face of it this does not meet those rules. It came from #3375 (first plugin open was slow), so it is a trade-off and needs numbers and a decision, not a quiet change.
- To measure on Windows weak + normal, 5 launches each, prewarm on vs. off (local switch, not committed): CPU of the app process tree + msedgewebview2 processes during the first 30 s, peak RSS and process count, disk read bytes; time to first plugin frame when a plugin IS opened (cold), with and without prewarm. Alternative to check: start the prewarm from a sign of use (hover or focus on the plugins/tools entry, opening the tools menu) instead of from launch.

## Read and fine (by code)
- fluent_icon_resolver.dart (29,620 lines): a generated const map, no runtime cost.
- bundled_plugin_seed_service.dart: per launch one DB read per bundled id; archives only after an app update.
- plugin_background_host.dart (1-120): background WebViews only on demand, LRU cap of 4.
- plugin_system_bloc.dart _onLoadPlugins: coalesced, DB reads only.

Files: FILES.tsv (234 rows: read yes/partial/no), ACTIONS.tsv (74 handler lines by file:line, not measured).
