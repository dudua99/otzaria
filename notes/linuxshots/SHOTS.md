# Real-app screenshots on Linux (Otzaria) — procedure

Maintainers REJECT screenshots rendered inside `flutter test` (widget tests): "bring real pictures".
A valid screenshot is a capture of the REAL Otzaria desktop app (a `flutter build`/`flutter test -d linux`
binary running on an X display), with the real library. This file is the procedure; the per-PR task is in
`notes/linuxshots/<N>.md`.

Rules (owner's, permanent):
- GIT IDENTITY dudua99 / 99@9900.co.il; `git config commit.gpgsign false`. NO Co-Authored-By / AI attribution anywhere.
- Never push to a PR branch, never force push, no PRs, no GitHub comments (gh does not work here anyway).
- NEVER open/Read/view an image file (PNG/JPG) with any tool — it poisons the session. Verify state ONLY from
  the widget-tree log lines the test prints, and image sizes from `identify`.
- Do not add or change any app code that goes to the PR. The screenshot test lives only in your checkout.
- Network: api.github.com and dl.google.com may be blocked. github.com release downloads,
  storage.googleapis.com, deb.debian.org / Ubuntu mirrors work.

## 1. Environment
Record `cat /etc/os-release`, `uname -m`, `nproc`, `free -g`, `df -h /`, `id -u`, `sudo -n true && echo sudo-ok`.

Build dependencies = exactly the CI job "Build (Linux)" in `.github/workflows/flutter_tests.yml` on upstream/dev
(`git fetch https://github.com/Otzaria/otzaria.git dev` → FETCH_HEAD). Read that job and replicate it:
apt packages (build-essential clang-14 cmake libblkid1 libcurl4-openssl-dev libglib2.0-dev libgtk-3-dev liblzma5
liblzma-dev libsecret-1-dev libsoup-3.0-dev libwebkit2gtk-4.1-dev libxkbcommon-dev ninja-build openjdk-17-jdk-headless
pkg-config xvfb xauth), clang/clang++ alternatives → clang-14, env CC/CXX/CFLAGS/CXXFLAGS/JAVA_HOME/WPE_SDK/PKG_CONFIG_PATH/
LD_LIBRARY_PATH/LIBRARY_PATH as in the job, Rust stable via rustup (sh.rustup.rs), the WPE runtime SDK via
`tool/ci/download_verified_wpe_sdk.sh x86_64 2.48.7 ca7e706c0ec2f66623fede2c369e3e13339448843e125f2ccd1553f4a3c4bcaf /tmp/wpe.tar.zst`
then `tar -C /opt -I zstd -xf /tmp/wpe.tar.zst`, and `python3 tool/ci/prepare_native_build_dependencies.py --platform linux --arch x64`
after `flutter pub get --enforce-lockfile`.
Plus for the capture: `openbox imagemagick xdotool x11-utils dbus-x11 fonts-noto-core libgl1-mesa-dri libegl1 mesa-utils`.

The CI builds inside `debian:bookworm-slim` because on Ubuntu 24.04 WPEPlatform's try_compile fails. PROVEN WAY on
this cloud machine (Ubuntu 24.04, run of 2.12 for #5658; Debian mirrors are 403 and there is no docker daemon, so no
chroot): build natively and give the WPE SDK the bookworm sonames it links against:
- apt (noble): `libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0`;
- from Ubuntu lunar (old-releases.ubuntu.com, `dpkg-deb -x`, copy the .so files into /opt/wpe-sdk/lib):
  `libicu72 72.1-3ubuntu2`, `libavif15 0.11.1-1ubuntu2`, `libdav1d6 1.0.0-2`;
- `libjpeg.so.62` built from libjpeg-turbo 2.1.5 source (github release tarball, `-DWITH_SIMD=OFF`, 6.2 ABI,
  i.e. without `-DWITH_JPEG8=ON`) into /opt/wpe-sdk/lib.
Then `pkg-config --exists wpe-platform-2.0` and the CMake WPEPlatform probe pass.
- `tool/ci/prepare_native_build_dependencies.py` pre-creates a CMakeCache with `CMAKE_INSTALL_PREFIX=/usr/local`; set
  it to `<repo>/build/linux/x64/debug/bundle` in that cache BEFORE the first build, otherwise `flutter test -d linux`
  cannot find `build/linux/x64/debug/bundle/otzaria`.
- `sh.rustup.rs` is 403 but rustup is preinstalled: `rustup update stable`. The WPE download script's release-URL
  fallback works (api.github.com is 403).
Record anything new in REPORT.md.

Hebrew UI (REQUIRED — the 1st run came out with English navigation labels "Library/Find/Learn/Search/Tools/Settings"
because the machine locale is not Hebrew; real users see Hebrew): `apt install locales && locale-gen he_IL.UTF-8`, run
Xvfb/openbox/flutter with `LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he`, and in the test set the app language to
Hebrew too if it still follows another locale (`SettingsRepository.keySettingsLanguage`, check lib/settings/l10n).
Log the navigation rail labels in every phase; they must be Hebrew (ספרייה/חיפוש/…) before any shot is taken.

Flutter 3.47.9: `curl -fSL https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.47.9-stable.tar.xz | tar -xJ -C /opt`
(git safe.directory '*'). `flutter config --enable-linux-desktop`.
If `flutter pub get` fails on a git pin: `cd ~/.pub-cache/git/cache/<package>-* && git fetch origin <sha>` and retry.

## 2. Library (real data, library v41)
Release tag `v41-20261126162443` of github.com/Otzaria/SeforimLibrary. Download with
`curl -fSL --retry 3 -o <f> https://github.com/Otzaria/SeforimLibrary/releases/download/v41-20261126162443/<asset>`:
- DB: `seforim-schema7.db.zst.part-000` (sha256 9ab3a8f4a98a573feec412333abc748a264d6c5f417ea06790a643165c2a45f2),
  `seforim-schema7.db.zst.part-001` (sha256 ae0cd413f8d657cb371f139e17027a22cc24b5c0ebc0077a72839cfb4aa691b0);
  `cat` the parts → `seforim-schema7.db.zst` (sha256 f768b8f871d51b3f97eac3a0c508a4d4b11f8620c42a2d5dc30da839ecd954ec) →
  `zstd -d -o $HOME/.local/share/otzaria/books/seforim.db`.
- Search index (when the task file asks for it, or when you have time: without it the app starts indexing and an
  "אינדוקס ספרים" toast shows in a corner — the owner said that is acceptable): `otzaria-library-index.tar.zst.part-000` (sha256 7420c6d0e0269af3939af6b63e8cf07d05ed7d714460a10f8d858008e5d06941),
  `.part-001` (sha256 bcaaf635d6209f85c9d0569305e089b3f15195a5407008fa90f9b849fcbe2094); whole archive sha256
  2f5dbbecadfb69fcfebf8e5a72226affc733a5daeeb8a027584bd0395dfeb467; extract so the Tantivy files end up in
  `$HOME/.local/share/otzaria/index/` (look at the tar listing first).
- `touch $HOME/.local/share/otzaria/library_loaded.marker`.
Verify every sha256. Delete the .zst files after extracting (disk). On Linux, per-user mode, the app's data root is
`$HOME/.local/share/otzaria` (lib/core/app_paths.dart), library = `<root>/books`, index = `<root>/index`.
If you run in a chroot, HOME inside the chroot is what counts.

## 3. Code to capture
- BEFORE = upstream/dev (record the sha).
- AFTER = the PR's own commits (listed in the task file) cherry-picked onto that same upstream/dev, in a separate
  local branch (never pushed). If the cherry-pick conflicts, stop and use instead: BEFORE = the PR's merge-base,
  AFTER = the PR head (then make sure the app opens the v41 library; report it). Record the exact SHAs.
- Both builds use the same Flutter 3.47.9 and the same library and the same window size.

## 4. Display and capture
```
Xvfb :99 -screen 0 1920x1080x24 -nolisten tcp & export DISPLAY=:99
dbus-launch --exit-with-session openbox & sleep 2
fc-match "Noto Sans Hebrew"   # record
```
Put `notes/linuxshots/shot_watch.sh` next to you and start it in the background BEFORE the test:
`bash shot_watch.sh /tmp/shots_<phase> /tmp/out <phase> &` — it waits for `ready_<name>.txt`, captures the Otzaria
window with ImageMagick, writes `done_<name>.txt`, and exits on `finished.txt`.

The screenshot test: copy `notes/linuxshots/template_shots_test.dart` to `integration_test/shots_<N>_test.dart` in your
checkout and adapt it to the task (it was written for Windows portable mode: REPLACE the `otzaria_data` isolation guard
with a check that `AppPaths.getLibraryPath()` is `$HOME/.local/share/otzaria/books`; keep the tour skip, the DEBUG banner
off, `_note` logging and the `_shot` handshake). Run:
`flutter test integration_test/shots_<N>_test.dart -d linux --dart-define=SHOTS_DIR=/tmp/shots_<phase>` (the first build
takes a while; use `--timeout none` if needed). Run BEFORE, `git checkout` AFTER, run again (same paths, phase names
`before`/`after`). Theme: dark = `ctx.read<SettingsBloc>().add(UpdateDarkMode(true))` (or the key
`SettingsRepository.keyDarkMode` + `keyFollowSystemTheme=false`) — check the current API in lib/settings.

Also set `SettingsRepository.keyAutoUpdateIndex` to false as soon as the App is up, and before every shot log whether
any Text containing "אינדוקס" or a progress indicator is on screen; there must be none (no toasts, no snackbars, no
dialogs except the one the task wants).

Log, in each phase, the facts that prove the state (book opened, menu entries found as Text widgets, enabled/disabled,
tab count, window size). That log is how the coordinator knows the picture shows the right thing.

## 5. Output
(When the task file names other branch names, e.g. `-real2` / `-shots2` for a re-run, use those.)
- Orphan branch `qa-shots/<N>-real` on origin with the PNGs at the ROOT (names from the task file) plus, when useful, a
  side-by-side crop made with `convert` (`-crop`, `+append`) of the area that changed. Build it with a temporary
  GIT_INDEX_FILE (`git hash-object -w`, `git update-index --add --cacheinfo`, `git write-tree`, `git commit-tree`) and push
  `<sha>:refs/heads/qa-shots/<N>-real`. If that branch exists, use `-real2`.
- Orphan branch `prbody/<N>-shots` with REPORT.md: environment (OS, native/chroot, Flutter, Rust, WPE), BEFORE/AFTER SHAs,
  library tag, window size and DPR, the full `[SHOTS]` log of both phases, `watch.log`, the list of PNGs with sizes, and
  everything that did not go as planned. Include the test file you used (`shots_<N>_test.dart`). First line of REPORT.md:
  `DONE` or `FAILED: <step>`.
- If the build cannot be made to work, still push `prbody/<N>-shots` with `FAILED: <step>`, the exact error and what you
  tried. Do not fall back to widget-test rendering.

## Lessons from run 6660 (3.12.2026) — apply in every run
- **Flutter 3.50.1**, not 3.47.9: upstream/dev declares `flutter: ">=3.50.1"`. Download `flutter_linux_3.50.1-stable.tar.xz` from storage.googleapis.com.
- **`unset RUST_BACKTRACE RUST_LIB_BACKTRACE`** before `flutter test -d linux`. With RUST_BACKTRACE=1 (exported by this cloud shell) the app segfaults ~4 s after start: a handled rusqlite error in libsearch_engine.so captures a backtrace and the unwinder crashes inside libflutter_linux_gtk.so.
- **Smart search (semantic):** current dev downloads `raw.githubusercontent.com/Otzaria/otzaria/dev/assets/semantic/catalog.json`, which recommends the "דעת" model (daas-p256) whose vector asset names cannot be discovered here (api.github.com 403). To use the qa491 assets (model `model-meivin-qa491-int8-v1`, vectors `vectors-qa491-v41-20261126162443` / `otzaria-vectors-0e87cbd9-v41-base.*`), stage them in `<root>/semantic-import/meivin-qa491-onnx/` and `<root>/semantic-import/vectors/`, block only the catalog host for the app run (`/etc/hosts` 0.0.0.0 raw.githubusercontent.com + NO_PROXY), delete a cached `books/semantic-model-catalog.json`, and restore /etc/hosts afterwards. Details: `git show origin/prbody/6660-shots:REPORT.md`.

## Lessons from run 7686a (21.12.2026) — smart search shots on current dev
1. **The bundled catalog now forces the "דעת" model.** Current dev loads `assets/semantic/catalog.json` from the app bundle (SemanticCatalogClient.bundled) on every start, `recommended: daas-p256-e4l8-v2` (vectors prefix `vectors-daas-p256-windows-`). Blocking raw.githubusercontent.com (6660's trick) is no longer enough: the job looked only for Daas vectors and failed with `network: GitHub API returned 403 …/SeforimLibrary/releases`; the Daas vector asset names cannot be discovered here (api.github.com and github.com release HTML pages are 403).
   Fix used, **harness only, no app code**: the screenshot test installs a mock handler for the `flutter/assets` channel that forwards every asset to the real bundle and, for `assets/semantic/catalog.json` only, serves the same JSON without the `recommended` key. The app then takes its built-in model path (modelChoice=meivin, catalogLabel=null → qa491), exactly the state 6660 reached. The dialog code under test reads only the repository's availability/coverage, not the model identity.
2. **Install job without the online lookup:** the test turned the app's offline mode ON only for the `enableAndDownload()` call (semantic_staged_import.dart `locate()` then adopts the staged set without the 403 API lookup) and OFF right after (logged `offline mode OFF again: false`). All shots were taken with offline mode OFF. /etc/hosts blocked raw.githubusercontent.com during the runs (NO_PROXY set) and was restored afterwards.
3. BEFORE was run 5 times while building the test (2 failed install attempts as above, 1 history lookup bug in the test, 1 overlapping run); only the last BEFORE run's PNGs/log are used. AFTER ran once. Settings/history persist between runs in the same data root: the fuzzy history entry "גמילות + חסדים" was re-made in each run (menu showed exactly 1 matching entry), and BEFORE left the global dialog's remembered mode at fuzzy — AFTER started from that same stored state (which is the case the fix handles). No FLUTTER ERROR lines in the final runs.


Full report: `git show origin/prbody/7686a-shots:REPORT.md` (harness: integration_test/shots_7686_test.dart in that report).
