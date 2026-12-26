claim: fix-8231
worker: 00-B
time: 2026-12-26T21:13:12Z
what: Android/other-platform open-with for plugin files
instructions: FIX.md + notes/in/8231.md
wip: wip/fix-8231 db89b3752
done so far:
- failing contract test test/android/plugin_file_open_with_test.dart (2 fail on dev 29ee380c6, router test passes)
next: IncomingPluginFile.kt (copy content:// to cache/opened_plugins/<ts>/<name>, build otzaria://plugin/install-local?path=), intent-filter in AndroidManifest, JVM unit test via standalone gradle (no Android SDK: dl.google.com blocked, no KVM)
heartbeat: 2026-12-26T21:21:03Z
done: prbody/8231-fix a4811ac0a (2026-12-26T21:28:44Z)
