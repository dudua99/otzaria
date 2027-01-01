claim: fix-re8697
worker: 00-D
time: 2027-01-01T11:35:54Z
what: new PR in place of #8697: private temp dirs on Linux (plugin uploads, remote files, font faces)
instructions: FIX.md + notes/jan01.md section re8697
wip: wip/fix-re8697 659fd6066
done so far:
- failing test test/plugins/services/linux_private_temp_dirs_test.dart (2 fails on dev 2504df15e)
- design: stable per-user dir: Linux $XDG_CACHE_HOME/otzaria or ~/.cache/otzaria/<name>, 0700 + isPrivateDirectory (owner/mode/link), fail closed; other OS unchanged (systemTemp already per-user). helper lib/utils/file/private_work_directory.dart (uncommitted yet)
- setup note: apt-get install libgtk-3-dev needed for super_native_extensions build
next: wire helper into plugin_file_server _uploadDir, plugin_remote_file_cache root+fetch, system_font_locator_io _resolveFace; update tests using systemTemp/otzaria_plugin_uploads
heartbeat: 2027-01-01T12:00:51Z fix wired (helper + 3 users), wip c748ee642; a race of parallel isPrivateDirectory probes fixed by one in-flight check; running related tests
done: prbody/re8697-fix 9d63c51 (READY, branch fix/private-temp-dirs-linux @ cc56500b0) 2027-01-01T12:13:13Z
note: wip/fix-re8697 was force-pushed by mistake once (no work lost)
