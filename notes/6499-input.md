# #6499 [linux] Plugins using a module script or relative fetch() never load (file:// with file access off) — e.g. מראות תורה stuck on loader
filed: 2026-12-01 by aagprojectsteam-max | labels: אושר לבדיקה | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

## Bug

On Linux, the plugin **מראות תורה** (`io.github.yehudaplus.marot-torah` 0.1.2) never finishes loading. It stays on "טוען את ההמחשות…", and because the `#loading` overlay covers the page, none of its buttons can be clicked. No error is shown.

## Cause

On Linux, plugin tabs are loaded from `file://` (`pluginEntrypointUri` → `Uri.file(htmlPath)`), because `pluginAssetSchemeEnabled` is true only on macOS (`lib/plugins/services/plugin_asset_scheme.dart`). The plugin WebView also has `allowFileAccessFromFileURLs: false` and `allowUniversalAccessFromFileURLs: false`.

With those settings, WebKit gives the page an opaque origin. As a result:

- `<script type="module" src="app.js">` is blocked, because module scripts are fetched in CORS mode.
- Relative `fetch()` calls are blocked too (`TypeError: Load failed`). This plugin uses them for its `*.json` data and `models/*.glb`.

A failed module load fires `error` on the `<script>` element, not on `window`, so the plugin's own `window.onerror` handler never runs and the loading overlay stays forever.

Classic `<script src>` still works, which is why the other plugins load fine. This is the first plugin built with a module script plus relative fetches.

## Evidence

The checks ran on a copy of the installed plugin, in WebKitGTK 6.0 (the same WebCore as the WPE build used by the Linux WebView):

| How the page is loaded | Module script | Relative `fetch()` | Marot Torah |
|---|---|---|---|
| `file://`, file access **off** (current Linux setup) | blocked | `TypeError: Load failed` | stuck on the loader (no `__k3d`) |
| `file://`, file access on | ok | ok | loads (`#loading.done`) |
| custom scheme `otzaria-plugin://<id>/index.html`, no extra security-manager registration | ok | ok | loads (`#loading.done`) |

## Suggested fix

Serve plugins through the asset scheme on Linux as well, for example:

```dart
bool get pluginAssetSchemeEnabled =>
    !kIsWeb && (Platform.isMacOS || Platform.isLinux);
```

The Linux WebView in the fork already supports `resourceCustomSchemes` and `onLoadResourceWithCustomScheme` (`InAppWebView::RegisterCustomSchemes` → `webkit_web_context_register_uri_scheme`). Plugins would also keep the per-plugin origin isolation you already get on macOS, without the broad `allowFileAccessFromFileURLs` permission.

I have not built Otzaria with this change. The only thing verified is the WebKit behavior described above.

Environment: Otzaria 0.9.98 (Linux build), Ubuntu 26.04, GNOME/Wayland.

## Comments
**aagprojectsteam-max** 2026-12-01T12:45:
Update: I confirmed the cause inside Otzaria itself (Linux build 0.9.98) by patching only the installed plugin files. With the patch, the plugin loads and works.

What the plugin-side workaround does:

1. Load `app.js` and `bg.js` as **classic** scripts instead of `type="module"`. Each one is wrapped in `(function(){"use strict"; … }).call(undefined)`, so it keeps module-like scoping.
2. Add a small classic script that embeds the plugin's own `*.json` and `models/*.glb` files and answers relative `fetch()` calls for them from memory. Every other request goes to the real `fetch()`.

Nothing else changed: same `app.js`, same `manifest.json`, same Otzaria build. This confirms that the only blockers are the `file://` module load and the relative fetches.

It is only a stopgap, and every plugin that uses modules or reads its own files would need it. The proper fix is still to serve plugins through the asset scheme on Linux, as suggested above.

**Y-PLONI** 2026-12-02T19:30:
לבודק: יש לוודא שהמקום הנכון לתיקון הוא בצד התוכנה, ולא בצד הfork שלנו:
https://github.com/Otzaria/flutter_inappwebview

**palmoni5** 2026-12-02T20:48:
איזה בודק? ואת מה אישרת לבדיקה? את האישו?? 😊

