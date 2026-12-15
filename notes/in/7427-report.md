# #7427 — technical facts from the app report (anonymized; read by the PC, 15.12)
Report collected 15.12 ~12:35 local (10:35Z). App 0.9.98+99803, Windows 11, WebView2 runtime 158.0.4370.45 (machine-wide; per-user runtime missing). No WebView2 env vars/policies. Smart App Control off.

## Plugins
- 137 installed (all source=packaged), 133 enabled.
- On the report day, 29 plugins were updated in two batches: ~00:00–00:06 local (19) and ~11:21–11:29 local (10), i.e. ~1 hour before the report.
  Other big update days: 13.10 (17), 08.12 (14), 14.12 (12).
- Several plugins have errors that name two different release dirs (`plugins/installed/<id>/.release-<hash>/`) on different days, e.g.
  com.beit-hamikdash.rishon-3d-model (.release-d53c73e0, .release-730c23fe), org.vshinantem.shas-review (.release-d06d63e, .release-b5ab52f5).

## Error log (errors.txt section counts, 08.12–15.12)
- "Plugin WebView HWND fallback" ×20 and "WebView2 creation failure diagnostics" ×20 — EVERY launch: composition hosting fails at
  `CreateCoreWebView2CompositionControllerWithOptions callback`, HRESULT 0x8007139F (ERROR_INVALID_STATE) → all plugin WebViews run in HWND mode.
  The first URL each launch is a plugin's background.html / index.html. Diagnostics: prewarm ok (22ms), the app's own WebView2 holder process exists,
  4 other WebView2 browsers on the machine, 0 unreadable WebView2 processes.
- "Plugin WebView never created (silent blank)" ×1 (12.12): onWebViewCreated did not fire within 20s, plugin org.vshinantem.shas-review.
- "Plugin WebView process gone" ×3 (9–10.12): RENDER_PROCESS_UNRESPONSIVE, exit 259, plugin com.beit-hamikdash.rishon-3d-model.
- Unrelated noise: Library Update Error (checkForUpdate) ×43, App hang ×4 (recovered ×4), Startup heartbeat delay ×6, Indexing failures ×3.

## Reading
- Part 1 of #7427 (white screen when a short toast appears over a plugin) = the HWND-mode overlap bug: this machine is ALWAYS in HWND mode.
  Fixed in the fork (b9d64efa4, SetWindowRgn cut-out + snapshot under the overlay), pinned in dev by 52f77a74a (15.11) and PR #6882; not in 0.9.98.
- Part 2 (after an update some plugins show only a white page) matches #7339, where Y-PLONI found (14.12) that the PLUGIN updater had installed
  the plugins and that removing + reinstalling them through the "חנות תוספים" plugin made them open. The report shows a large plugin-update batch
  shortly before it was sent. The report does NOT say which plugins were blank.
