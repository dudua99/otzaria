DONE

# Real-app screen RECORDING for issue #5594 — scrollbar-thumb drag in a long book — Linux, before/after

Recorded from the real Otzaria Linux desktop binary (`flutter test integration_test/shots_5594_test.dart -d linux`, GTK runner on Xvfb :99 + openbox, Hebrew locale). The drags and the track click are **real X mouse input** sent with `xdotool` (mousedown / mousemove / mouseup on the X server) and delivered to the app through the GTK runner (`binding.shouldPropagateDevicePointerEvents = true`), so the X cursor is in the recording. Screen recorded with `ffmpeg -f x11grab -framerate 15 -video_size 1280x800 -i :99+0,0 -c:v libx264 -pix_fmt yuv420p` (the window client area is exactly 1280x800+0+0, logged via xwininfo). No widget-test rendering.

## Result in one paragraph

**With the scenario exactly as specified (בבא מציעא, window 1280x800) BEFORE and AFTER behave the same** — this is expected from the fix's own formula, not a capture problem: the fix moves the content by `min(range / thumbTravel, viewport)` per drag pixel. Here range ≈ 252,400 px, thumb travel = 699 − 35 = 664 px → **≈380 px of text per drag pixel, which is below one viewport (699 px)**, so the cap never applies; logged 380.1 px/drag-px in both phases, same landing dafs (יב: → נו: → נא. → קיח.). The task's "~1750 px per pixel" does not hold for בבא מציעא at this window size. Because a human check of a no-op pair is useless, I **additionally** recorded the identical scenario in a much longer book, **משנה ברורה** (18,119 lines, ≈3.5M px; the app opens it as the combined tab "משולב: משנה ברורה | ביאור הלכה"): BEFORE ≈ **5,090–5,250 px per drag pixel** (one fast-drag event jumped 1,050,327 px; the 60 px slow drag went from the start to סימן סו), AFTER ≈ **691–742 px per drag pixel = one viewport** (the 60 px slow drag reaches only סימן ח; the thumb moves 8 px for 60 px of mouse travel, i.e. it shows where the content really is and lags the cursor), while the **click on the track still jumps absolutely** to the end (סימן תרצד) in both. Files: `before_long.*` / `after_long.*`.

## Files (branch `qa-shots/5594-real`, at root)
```
after.gif  900x800 frames=135 duration=13.500000s  3575930 B
after.mp4  1280x800 frames=203 duration=13.533333s  1343986 B
after_long.gif  900x800 frames=137 duration=13.700000s  3889881 B
after_long.mp4  1280x800 frames=206 duration=13.733333s  1104010 B
after_long_step1.png  1280x800  280625 B
after_step1.png  1280x800  172004 B
before.gif  900x800 frames=136 duration=13.600000s  3111902 B
before.mp4  1280x800 frames=204 duration=13.600000s  1220884 B
before_long.gif  900x800 frames=148 duration=14.800000s  2392294 B
before_long.mp4  1280x800 frames=222 duration=14.800000s  745409 B
before_long_step1.png  1280x800  268285 B
before_step1.png  1280x800  170195 B
```
- `before.*`/`after.*` = the required scenario (בבא מציעא). `*_long.*` = the extra משנה ברורה pair (same steps, same window).
- MP4: full window 1280x800, 15 fps, h264 yuv420p. GIF: `fps=10,crop=900:800:380:0` (right 900 px of the window = the RTL reading pane + the scrollbar on its right + the hover label), palettegen(stats_mode=diff)/paletteuse(bayer 4), each ≤ 3.9 MB.
- `*_step1.png`: full window still (ImageMagick `import -window`) right after step 1, ~0.7 s after the mouse was released.
- Verified only with `identify`/`ffprobe` and the test's log; I did not open any image or video.

## Environment
```
PRETTY_NAME="Ubuntu 24.04.5 LTS"
VERSION_ID="24.04"
arch: x86_64  nproc: 4  uid: 0  sudo: ok
               total        used        free      shared  buff/cache   available
Mem:              15           0           4           0          10          14
/dev/vda        252G   27G   43G  38% /
Flutter 3.47.9 • channel stable • https://github.com/flutter/flutter.git
Framework • revision c197ca5199 (5 weeks ago) • 2026-10-29 10:10:20 -0400
Engine • hash 9e025265bef30b838c0c1b68cad19decf97048f2 (revision 89c39edfdf) (1 months ago) • 2026-10-27 19:51:20.000Z
Tools • Dart 3.13.7 • DevTools 2.60.0
rustc 1.100.1 (20ddd0171 2026-11-25)
cargo 1.100.1 (3acc79c0c 2026-11-05)
Ubuntu clang version 14.0.6
ffmpeg version 6.1.1-3ubuntu5 Copyright (c) 2000-2023 the FFmpeg developers
NotoSansHebrew-Regular.ttf: "Noto Sans Hebrew" "Regular"
Build host: NATIVE Ubuntu 24.04 (no chroot/docker), same workaround as the #5658/#5646 runs
WPE runtime SDK 2.48.7 x86_64 (sha256 ca7e706c…bcaaf, via the script's release-URL fallback; api.github.com 403) in /opt/wpe-sdk
  + bookworm sonames: apt noble libwoff1 libgstreamer-plugins-bad1.0-0 libgav1-1 libyuv0;
    lunar debs (old-releases): libicu72 72.1-3ubuntu2 (main), libavif15 0.11.1-1ubuntu2 + libdav1d6 1.0.0-2 (universe);
    libjpeg.so.62 from libjpeg-turbo 2.1.5 (-DWITH_SIMD=OFF). ldd: no missing libs; pkg-config wpe-* OK.
Env as CI job 'Build (Linux)': CC=clang CXX=clang++ (alternatives -> clang-14), CFLAGS/CXXFLAGS=-Wno-error=unknown-warning-option,
  JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64, WPE_SDK/PKG_CONFIG_PATH/LD_LIBRARY_PATH/LIBRARY_PATH=/opt/wpe-sdk/lib...
prepare_native_build_dependencies.py OK; CMakeCache had no CMAKE_INSTALL_PREFIX -> appended <repo>/build/linux/x64/debug/bundle before the first build.
Display: Xvfb :99 1920x1080x24 + openbox (dbus-launch). Locale: LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8 LANGUAGE=he (locale-gen).
App language = system -> Hebrew; nav rail logged Hebrew in every run (forcing 'he' not needed).
```

## Code
- BEFORE = upstream/dev `36d192fb1c2c9e27e7293110e798420d241d5654` (Otzaria/otzaria dev fetched 2026-12-02; note: dev has moved past the 13492a654 named in the task file).
- AFTER = local branch `shots-after` `9ee3218203f0790b6288ed13631588b20a9a6cb7` = upstream/dev + clean cherry-picks of 26c7ac339 → 983c3eec6 (test) and 47eda95bb → 9ee321820 (fix, `lib/widgets/feedback/scrollable_positioned_list_scrollbar.dart`). Never pushed.
- Same Flutter 3.47.9, same library, same window 1280x800 at (0,0), DPR 1.0 (view 1280x800 physical), light theme.

## Library
- SeforimLibrary `v41-20261126162443`. DB parts sha256 verified (9ab3a8f4…, ae0cd413…), whole f768b8f8… verified → `/root/.local/share/otzaria/books/seforim.db` (4,352,114,688 B).
- Search index parts verified (7420c6d0…, bcaaf635…), whole 2f5dbbec… verified; tar has top-level `index/` → extracted into `/root/.local/share/otzaria`. `library_loaded.marker` touched.
- Guard: `AppPaths.getLibraryPath()` == `/root/.local/share/otzaria/books` (portable=false) — passed in all 4 runs.

## Scenario (identical in every run)
Book opened with `TextBookTab(book, index: 0)` + NavigateToScreen(reading), default view (continuousReadingMode=false, pageShape=false, split=true as the app defaults to). X pointer parked mid-window, recording started (handshake), then:
1. pause 1 s; xdotool: mousedown on the thumb centre, 30 moves of 2 px (60 px) 50 ms apart, mouseup; pause ~1 s; still PNG `<phase>_step1.png`;
2. 10 moves of 25 px (250 px) 20 ms apart; pause;
3. 15 moves of −2 px (30 px up) 50 ms apart; pause;
4. click on the track 20 px above its bottom (outside the thumb), pointer moved off the track, pause 1.5 s; recording stopped.
"content moved / drag px" and "max single jump" come from a listener on the list's ScrollPosition during each drag.
Before every step: 0 texts containing "אינדוקס", 0 progress indicators, 0 snackbars, 0 dialogs.

## Per-step table — BEFORE — בבא מציעא (required)

| step | first visible item (line) | heRef | scroll offset px | maxScrollExtent px | thumb rect (window px) | content moved / drag px | max single jump px |
|---|---|---|---|---|---|---|---|
| start | 0 (0) | בבא מציעא | 0 | 252476 | L1195 T96 R1203 B131 | – | – |
| after step1 | 398 (398) | בבא מציעא, דף יב: | 22825 | 252372 | L1195 T156 R1203 B191 | 380.1 | 3801 |
| after step2 | 1846 (1846) | בבא מציעא, דף נו: | 117785 | 252330 | L1195 T406 R1203 B441 | 380.1 | 76015 |
| after step3 | 1676 (1676) | בבא מציעא, דף נא. | 106416 | 252340 | L1195 T376 R1203 B411 | 378.9 | 3042 |
| after step4 click | 3873 (3873) | בבא מציעא, דף קיח. | 251380 | 252338 | L1195 T758 R1203 B792 | – | – |

## Per-step table — AFTER — בבא מציעא (required)

| step | first visible item (line) | heRef | scroll offset px | maxScrollExtent px | thumb rect (window px) | content moved / drag px | max single jump px |
|---|---|---|---|---|---|---|---|
| start | 0 (0) | בבא מציעא | 0 | 252476 | L1195 T96 R1203 B131 | – | – |
| after step1 | 397 (397) | בבא מציעא, דף יב: | 22831 | 252450 | L1195 T156 R1203 B191 | 380.2 | 4563 |
| after step2 | 1846 (1846) | בבא מציעא, דף נו: | 117810 | 252332 | L1195 T406 R1203 B441 | 380.1 | 57025 |
| after step3 | 1676 (1676) | בבא מציעא, דף נא. | 106421 | 252304 | L1195 T376 R1203 B411 | 379.6 | 3005 |
| after step4 click | 3873 (3873) | בבא מציעא, דף קיח. | 251345 | 252302 | L1195 T758 R1203 B792 | – | – |

## Per-step table — BEFORE — משנה ברורה (extra)

| step | first visible item (line) | heRef | scroll offset px | maxScrollExtent px | thumb rect (window px) | content moved / drag px | max single jump px |
|---|---|---|---|---|---|---|---|
| start | 0 (0) | משנה ברורה | 0 | 3510840 | L1191 T100 R1199 B135 | – | – |
| after step1 | 1738 (1738) | משנה ברורה, סימן סו | 283917 | 3450182 | L1191 T154 R1199 B189 | 5090.7 | 57098 |
| after step2 | 8578 (8578) | משנה ברורה, סימן שיח | 1577021 | 3414044 | L1191 T403 R1199 B438 | 5252.5 | 1050327 |
| after step3 | 7754 (7754) | משנה ברורה, סימן שה | 1412588 | 3367722 | L1191 T375 R1199 B410 | 5191.2 | 41530 |
| after step4 click | 18044 (18044) | משנה ברורה, סימן תרצד | 3344111 | 3351532 | L1191 T755 R1199 B790 | – | – |

## Per-step table — AFTER — משנה ברורה (extra)

| step | first visible item (line) | heRef | scroll offset px | maxScrollExtent px | thumb rect (window px) | content moved / drag px | max single jump px |
|---|---|---|---|---|---|---|---|
| start | 0 (0) | משנה ברורה | 0 | 3510840 | L1191 T100 R1199 B135 | – | – |
| after step1 | 224 (224) | משנה ברורה, סימן ח | 41729 | 3500087 | L1191 T108 R1199 B142 | 695.1 | 5642 |
| after step2 | 1195 (1195) | משנה ברורה, סימן מג | 193989 | 3467045 | L1191 T137 R1199 B171 | 691.0 | 103650 |
| after step3 | 1041 (1041) | משנה ברורה, סימן לו | 173850 | 2836400 | L1191 T140 R1199 B175 | 741.7 | 5590 |
| after step4 click | 18039 (18039) | משנה ברורה, סימן תרצד | 2818870 | 2827202 | L1191 T755 R1199 B789 | – | – |

## [SHOTS] log — before
```
phase=before paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
exact "בבא מציעא" matches: [בבא מציעא [סדר נזיקין | תלמוד בבלי, סדר נזיקין]]
open tabs: [TextBookTab:"בבא מציעא"] current=0 book="בבא מציעא" [תלמוד בבלי, סדר נזיקין] lines=3896 toc=1 continuous=false supportsContinuous=true split=true pageShape=false commentators=2
x window id=8388611 client=1280x800+0+0 windowManager=1280x800 view=1280x800 dpr=1.0
pane=L0 T96 R1205 B795 track=L1193 T96 R1205 B795 thumb=L1195 T96 R1203 B131
pre-record nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
start: firstItem=0 line=0 heRef="בבא מציעא" items=3896 offset=0 max=252476 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
step1 slow down 60px: xdotool drag from (1199,113) by 60 px in 30 steps, 50ms apart
step1 slow down 60px: xdotool rc=0 scrollUpdates=9 total=22807px maxSingleJump=3801px perDragPx=380.1
after step1: firstItem=398 line=398 heRef="בבא מציעא, דף יב:" items=3896 offset=22825 max=252372 viewport=699 thumb=L1195 T156 R1203 B191 track=L1193 T96 R1205 B795
pre-shot step1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
step2 fast down 250px: xdotool drag from (1199,174) by 250 px in 10 steps, 20ms apart
step2 fast down 250px: xdotool rc=0 scrollUpdates=3 total=95018px maxSingleJump=76015px perDragPx=380.1
after step2: firstItem=1846 line=1846 heRef="בבא מציעא, דף נו:" items=3896 offset=117785 max=252330 viewport=699 thumb=L1195 T406 R1203 B441 track=L1193 T96 R1205 B795
step3 slow up 30px: xdotool drag from (1199,423) by -30 px in 15 steps, 50ms apart
step3 slow up 30px: xdotool rc=0 scrollUpdates=6 total=-11367px maxSingleJump=3042px perDragPx=378.9
after step3: firstItem=1676 line=1676 heRef="בבא מציעא, דף נא." items=3896 offset=106416 max=252340 viewport=699 thumb=L1195 T376 R1203 B411 track=L1193 T96 R1205 B795
step4: xdotool click on track at (1199,775) window y=775 track=L1193 T96 R1205 B795 thumb=L1195 T376 R1203 B411
after step4 click: firstItem=3873 line=3873 heRef="בבא מציעא, דף קיח." items=3896 offset=251380 max=252338 viewport=699 thumb=L1195 T758 R1203 B792 track=L1193 T96 R1205 B795
end indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
TABLE
finished
```
watch.log (before):
```
12:50:15.497 watching /tmp/shots_before
12:52:25.260 recording started pid=10929 area=1280x800+0+0 alive=yes
12:52:30.202 captured step1 wid=8388611 size=1280x800
12:52:37.845 recording stopped rc=255 size=1220884
12:52:38.050 finished
```

## [SHOTS] log — after
```
phase=after paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
exact "בבא מציעא" matches: [בבא מציעא [סדר נזיקין | תלמוד בבלי, סדר נזיקין]]
open tabs: [TextBookTab:"בבא מציעא"] current=0 book="בבא מציעא" [תלמוד בבלי, סדר נזיקין] lines=3896 toc=1 continuous=false supportsContinuous=true split=true pageShape=false commentators=2
x window id=8388611 client=1280x800+0+0 windowManager=1280x800 view=1280x800 dpr=1.0
pane=L0 T96 R1205 B795 track=L1193 T96 R1205 B795 thumb=L1195 T96 R1203 B131
pre-record nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
start: firstItem=0 line=0 heRef="בבא מציעא" items=3896 offset=0 max=252476 viewport=699 thumb=L1195 T96 R1203 B131 track=L1193 T96 R1205 B795
step1 slow down 60px: xdotool drag from (1199,113) by 60 px in 30 steps, 50ms apart
step1 slow down 60px: xdotool rc=0 scrollUpdates=9 total=22813px maxSingleJump=4563px perDragPx=380.2
after step1: firstItem=397 line=397 heRef="בבא מציעא, דף יב:" items=3896 offset=22831 max=252450 viewport=699 thumb=L1195 T156 R1203 B191 track=L1193 T96 R1205 B795
pre-shot step1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
step2 fast down 250px: xdotool drag from (1199,174) by 250 px in 10 steps, 20ms apart
step2 fast down 250px: xdotool rc=0 scrollUpdates=3 total=95037px maxSingleJump=57025px perDragPx=380.1
after step2: firstItem=1846 line=1846 heRef="בבא מציעא, דף נו:" items=3896 offset=117810 max=252332 viewport=699 thumb=L1195 T406 R1203 B441 track=L1193 T96 R1205 B795
step3 slow up 30px: xdotool drag from (1199,424) by -30 px in 15 steps, 50ms apart
step3 slow up 30px: xdotool rc=0 scrollUpdates=7 total=-11387px maxSingleJump=3005px perDragPx=379.6
after step3: firstItem=1676 line=1676 heRef="בבא מציעא, דף נא." items=3896 offset=106421 max=252304 viewport=699 thumb=L1195 T376 R1203 B411 track=L1193 T96 R1205 B795
step4: xdotool click on track at (1199,775) window y=775 track=L1193 T96 R1205 B795 thumb=L1195 T376 R1203 B411
after step4 click: firstItem=3873 line=3873 heRef="בבא מציעא, דף קיח." items=3896 offset=251345 max=252302 viewport=699 thumb=L1195 T758 R1203 B792 track=L1193 T96 R1205 B795
end indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
TABLE
finished
```
watch.log (after):
```
12:52:54.075 watching /tmp/shots_after
12:54:55.718 recording started pid=12399 area=1280x800+0+0 alive=yes
12:55:00.487 captured step1 wid=8388611 size=1280x800
12:55:08.151 recording stopped rc=255 size=1343986
12:55:08.357 finished
```

## [SHOTS] log — before_long
```
phase=before_long paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
exact "משנה ברורה" matches: [משנה ברורה [משנה ברורה | הלכה, שולחן ערוך, מפרשים, משנה ברורה]]
open tabs: [CombinedTab:"משולב: משנה ברורה | ביאור הלכה"] current=0 book="משנה ברורה" [הלכה, שולחן ערוך, מפרשים, משנה ברורה] lines=18119 toc=1 continuous=false supportsContinuous=false split=true pageShape=false commentators=1
x window id=8388611 client=1280x800+0+0 windowManager=1280x800 view=1280x800 dpr=1.0
pane=L412 T100 R1201 B791 track=L1189 T100 R1201 B791 thumb=L1191 T100 R1199 B135
pre-record nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
start: firstItem=0 line=0 heRef="משנה ברורה" items=18119 offset=0 max=3510840 viewport=691 thumb=L1191 T100 R1199 B135 track=L1189 T100 R1201 B791
step1 slow down 60px: xdotool drag from (1195,117) by 60 px in 30 steps, 50ms apart
step1 slow down 60px: xdotool rc=0 scrollUpdates=8 total=305439px maxSingleJump=57098px perDragPx=5090.7
after step1: firstItem=1738 line=1738 heRef="משנה ברורה, סימן סו" items=18119 offset=283917 max=3450182 viewport=691 thumb=L1191 T154 R1199 B189 track=L1189 T100 R1201 B791
pre-shot step1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
step2 fast down 250px: xdotool drag from (1195,171) by 250 px in 10 steps, 20ms apart
step2 fast down 250px: xdotool rc=0 scrollUpdates=3 total=1313118px maxSingleJump=1050327px perDragPx=5252.5
after step2: firstItem=8578 line=8578 heRef="משנה ברורה, סימן שיח" items=18119 offset=1577021 max=3414044 viewport=691 thumb=L1191 T403 R1199 B438 track=L1189 T100 R1201 B791
step3 slow up 30px: xdotool drag from (1195,421) by -30 px in 15 steps, 50ms apart
step3 slow up 30px: xdotool rc=0 scrollUpdates=6 total=-155735px maxSingleJump=41530px perDragPx=5191.2
after step3: firstItem=7754 line=7754 heRef="משנה ברורה, סימן שה" items=18119 offset=1412588 max=3367722 viewport=691 thumb=L1191 T375 R1199 B410 track=L1189 T100 R1201 B791
step4: xdotool click on track at (1195,771) window y=771 track=L1189 T100 R1201 B791 thumb=L1191 T375 R1199 B410
after step4 click: firstItem=18044 line=18044 heRef="משנה ברורה, סימן תרצד" items=18119 offset=3344111 max=3351532 viewport=691 thumb=L1191 T755 R1199 B790 track=L1189 T100 R1201 B791
end indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
TABLE
finished
```
watch.log (before_long):
```
12:58:10.770 watching /tmp/shots_before_long
13:00:18.881 recording started pid=15398 area=1280x800+0+0 alive=yes
13:00:24.387 captured step1 wid=8388611 size=1280x800
13:00:32.668 recording stopped rc=255 size=745409
13:00:32.874 finished
```

## [SHOTS] log — after_long
```
phase=after_long paths portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books index=/root/.local/share/otzaria/index
tour visible: 0
language code=system locale=he LANG=he_IL.UTF-8
nav rail labels: [ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
tabs closed; dark=false followSystem=false autoUpdateIndex=false indexUpdateMode=IndexUpdateMode.off
exact "משנה ברורה" matches: [משנה ברורה [משנה ברורה | הלכה, שולחן ערוך, מפרשים, משנה ברורה]]
open tabs: [CombinedTab:"משולב: משנה ברורה | ביאור הלכה"] current=0 book="משנה ברורה" [הלכה, שולחן ערוך, מפרשים, משנה ברורה] lines=18119 toc=1 continuous=false supportsContinuous=false split=true pageShape=false commentators=1
x window id=8388611 client=1280x800+0+0 windowManager=1280x800 view=1280x800 dpr=1.0
pane=L412 T100 R1201 B791 track=L1189 T100 R1201 B791 thumb=L1191 T100 R1199 B135
pre-record nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות] indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
start: firstItem=0 line=0 heRef="משנה ברורה" items=18119 offset=0 max=3510840 viewport=691 thumb=L1191 T100 R1199 B135 track=L1189 T100 R1201 B791
step1 slow down 60px: xdotool drag from (1195,117) by 60 px in 30 steps, 50ms apart
step1 slow down 60px: xdotool rc=0 scrollUpdates=10 total=41709px maxSingleJump=5642px perDragPx=695.1
after step1: firstItem=224 line=224 heRef="משנה ברורה, סימן ח" items=18119 offset=41729 max=3500087 viewport=691 thumb=L1191 T108 R1199 B142 track=L1189 T100 R1201 B791
pre-shot step1 indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0
step2 fast down 250px: xdotool drag from (1195,125) by 250 px in 10 steps, 20ms apart
step2 fast down 250px: xdotool rc=0 scrollUpdates=3 total=172750px maxSingleJump=103650px perDragPx=691.0
after step2: firstItem=1195 line=1195 heRef="משנה ברורה, סימן מג" items=18119 offset=193989 max=3467045 viewport=691 thumb=L1191 T137 R1199 B171 track=L1189 T100 R1201 B791
step3 slow up 30px: xdotool drag from (1195,154) by -30 px in 15 steps, 50ms apart
step3 slow up 30px: xdotool rc=0 scrollUpdates=6 total=-22250px maxSingleJump=5590px perDragPx=741.7
after step3: firstItem=1041 line=1041 heRef="משנה ברורה, סימן לו" items=18119 offset=173850 max=2836400 viewport=691 thumb=L1191 T140 R1199 B175 track=L1189 T100 R1201 B791
step4: xdotool click on track at (1195,771) window y=771 track=L1189 T100 R1201 B791 thumb=L1191 T140 R1199 B175
after step4 click: firstItem=18039 line=18039 heRef="משנה ברורה, סימן תרצד" items=18119 offset=2818870 max=2827202 viewport=691 thumb=L1191 T755 R1199 B789 track=L1189 T100 R1201 B791
end indexingTexts=0 progressIndicators=0 snackbars=0 dialogs=0 nav=[ספרייה, איתור, עיון, חיפוש, כלים, הגדרות]
TABLE
finished
```
watch.log (after_long):
```
12:55:44.694 watching /tmp/shots_after_long
12:57:48.768 recording started pid=13912 area=1280x800+0+0 alive=yes
12:57:53.614 captured step1 wid=8388611 size=1280x800
12:58:01.516 recording stopped rc=255 size=1104010
12:58:01.721 finished
```

## What did not go as planned / notes
1. **Required scenario shows no difference** (see top). Cause: for בבא מציעא at 1280x800 the old ratio (≈380 px/drag-px) is already below the new cap (one viewport ≈ 699 px), so the fix's `math.min` returns the old value, and the thumb follows the content exactly as before. The AFTER build is the fixed one — proven by the משנה ברורה AFTER run made from the same `shots-after` checkout right after it (cap observed: 691–742 px/drag-px vs 5,090–5,250 BEFORE). Small offset differences between the two בבא מציעא runs (22,825 vs 22,831 etc.) come from row-height estimation (maxScrollExtent refines while scrolling), not from the fix.
2. Extra pair added on my own initiative (משנה ברורה, chosen as a long book: 18,119 lines ≈ 3.5M px). The app opens it via TextBookTab as a CombinedTab "משולב: משנה ברורה | ביאור הלכה" (app default), reading pane L412–R1201, so its scrollbar is the combined view's one.
3. In משנה ברורה AFTER step 3, maxScrollExtent dropped from 3,467,045 to 2,836,400 (extent estimation refined after content near the top was measured); the track click still landed on the last סימן (תרצד) in both phases.
4. Not shown by these steps: "dragging the thumb over the whole track no longer reaches the end" — with the cap, 664 px of track × 691 px ≈ 459k px < 2.8M px, consistent with AFTER step 2 reaching only סימן מג; no full-track drag was recorded.
5. ffmpeg stopped with SIGINT (equivalent of `q`), exit code 255 is ffmpeg's normal code for that; ffprobe reads all files fine (≈13.5–14.8 s each).
6. The first run of each phase was the final run (no failed attempts); build first time OK. Library update check logs a 403 from api.github.com; no toast appeared.

## Watcher used (local, derived from notes/linuxshots/shot_watch.sh)
```bash
#!/usr/bin/env bash
# Usage: rec_watch.sh <SHOTS_DIR> <OUT_DIR> <prefix>
# Derived from notes/linuxshots/shot_watch.sh. ready_rec_start.txt (content "W H X Y" = client area on :99)
# starts ffmpeg x11grab -> <OUT_DIR>/<prefix>.mp4; ready_rec_stop.txt stops it (SIGINT = like 'q');
# any other ready_<name>.txt captures the Otzaria window to <OUT_DIR>/<prefix>_<name>.png.
set -u
D=$1; O=$2; P=$3
mkdir -p "$D" "$O"
log() { echo "$(date -u +%H:%M:%S.%3N) $*" >> "$D/watch.log"; }
log "watching $D"
FF=""
while [ ! -f "$D/finished.txt" ]; do
  for r in "$D"/ready_*.txt; do
    [ -e "$r" ] || continue
    n=$(basename "$r" .txt); n=${n#ready_}
    [ -f "$D/done_$n.txt" ] && continue
    case "$n" in
      rec_start)
        read -r W H X Y < "$r"
        rm -f "$O/$P.mp4"
        ffmpeg -nostdin -y -f x11grab -framerate 15 -video_size ${W}x${H} -i :99+${X},${Y} -c:v libx264 -pix_fmt yuv420p "$O/$P.mp4" > "$D/ffmpeg.log" 2>&1 &
        FF=$!
        sleep 1.5
        log "recording started pid=$FF area=${W}x${H}+${X}+${Y} alive=$(kill -0 $FF 2>/dev/null && echo yes || echo no)"
        ;;
      rec_stop)
        if [ -n "$FF" ]; then kill -INT $FF; wait $FF; log "recording stopped rc=$? size=$(stat -c %s "$O/$P.mp4" 2>/dev/null)"; fi
        ;;
      *)
        f="$O/${P}_$n.png"
        wid=$(xdotool search --onlyvisible --classname otzaria 2>/dev/null | tail -1)
        [ -n "$wid" ] || wid=$(xdotool search --onlyvisible --class otzaria 2>/dev/null | tail -1)
        if [ -n "$wid" ]; then import -window "$wid" "$f" 2>>"$D/watch.log"; else import -window root "$f" 2>>"$D/watch.log"; fi
        log "captured $n wid=${wid:-root} size=$(identify -format '%wx%h' "$f" 2>/dev/null)"
        ;;
    esac
    : > "$D/done_$n.txt"
  done
  sleep 0.2
done
[ -n "$FF" ] && kill -0 $FF 2>/dev/null && { kill -INT $FF; wait $FF; log "recording stopped at finish"; }
log "finished"
```

## Test file used (local only, integration_test/shots_5594_test.dart)
```dart
// Local-only helper for the #5594 recording (never committed).
// Drives the real Otzaria Linux app; rec_watch.sh records the screen with ffmpeg
// and captures stills. The scrollbar drags are REAL X mouse input (xdotool),
// propagated to the app (shouldPropagateDevicePointerEvents = true).
// Run: flutter test integration_test/shots_5594_test.dart -d linux --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after>

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/data/repository/data_repository.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/models/books.dart';
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/utils/reading_layout.dart';
import 'package:otzaria/text_book/view/reading_viewport/reading_scrollbar_label.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/widgets/feedback/scrollable_positioned_list_scrollbar.dart';
import 'package:otzaria/widgets/navigation/nav_rail_column.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _title = String.fromEnvironment('BOOK', defaultValue: 'בבא מציעא');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

String _r(Rect r) =>
    'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

final _letters = RegExp(r'[֐-׿A-Za-z0-9]');

List<String> _navLabels() {
  final rail = find.byType(NavRailColumn);
  if (rail.evaluate().isEmpty) return const ['<no NavRailColumn>'];
  return [
    for (final e in find
        .descendant(of: rail.first, matching: find.byType(Text))
        .evaluate())
      ((e.widget as Text).data ?? '').trim(),
  ].where((t) => _letters.hasMatch(t)).toList();
}

String _noise() {
  final idx = find.textContaining('אינדוקס').evaluate().length;
  final prog = find.byType(LinearProgressIndicator).evaluate().length +
      find.byType(CircularProgressIndicator).evaluate().length;
  final snacks = find.byType(SnackBar).evaluate().length;
  return 'indexingTexts=$idx progressIndicators=$prog snackbars=$snacks '
      'dialogs=${find.byType(Dialog).evaluate().length}';
}

Future<String> _sh(List<String> args) async {
  final r = await Process.run(args.first, args.sublist(1));
  return '${r.stdout}'.trim() + ('${r.stderr}'.trim().isEmpty ? '' : ' ERR:${r.stderr}'.trim());
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('scrollbar drag (#5594) $_phase', timeout: Timeout.none, (
    tester,
  ) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false; // no DEBUG ribbon
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    final libPath = await AppPaths.getLibraryPath();
    final idxPath = await AppPaths.getIndexPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note(
      'phase=$_phase paths portable=${AppPaths.isPortable} root=${await AppPaths.getDataRootPath()} lib=$libPath index=$idxPath',
    );
    if (libPath != expected) {
      _note('ABORT: library path $libPath != $expected');
      File('$_dir/finished.txt').writeAsStringSync('fail');
      exit(3);
    }
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    final library = await DataRepository.instance.library;
    await _pumpFor(tester, const Duration(seconds: 10));
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    await _pumpFor(tester, const Duration(seconds: 1));
    _note('language code=${settings.state.settingsLanguageCode} '
        'locale=${Platform.localeName} LANG=${Platform.environment['LANG']}');
    var nav = _navLabels();
    _note('nav rail labels: $nav');
    if (!nav.contains('ספרייה')) {
      settings.add(const UpdateSettingsLanguageCode('he'));
      await _pumpFor(tester, const Duration(seconds: 2));
      nav = _navLabels();
      _note('forced language he; nav rail labels: $nav');
    }
    settings.add(const UpdateThemeMode(ThemeMode.light));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 800));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(seconds: 2));
    _note('tabs closed; dark=${settings.state.isDarkMode} '
        'followSystem=${settings.state.followSystemTheme} '
        'autoUpdateIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)} '
        'indexUpdateMode=${IndexUpdateMode.readStored()}');

    final books = library.getAllBooks().whereType<TextBook>().toList();
    final m = books.where((b) => b.title == _title).toList();
    _note('exact "$_title" matches: ${[for (final b in m) '${b.title} [${b.category?.title} | ${b.categoryPath}]']}');
    final book = m.firstWhere(
      (b) => '${b.categoryPath}${b.category?.title}'.contains('בבלי'),
      orElse: () => m.first,
    );
    final tab = TextBookTab(book: book, index: 0);
    tabs.add(AddTab(tab));
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.reading));
    await _waitUntil(tester, () => tab.bloc.state is TextBookLoaded);
    await _pumpFor(tester, const Duration(seconds: 6));
    var st = tab.bloc.state as TextBookLoaded;
    _note('open tabs: ${[for (final t in tabs.state.tabs) '${t.runtimeType}:"${t.title}"']} current=${tabs.state.currentTabIndex} '
        'book="${st.book.title}" [${book.categoryPath}] lines=${st.content.length} toc=${st.tableOfContents.length} '
        'continuous=${st.continuousReadingMode} supportsContinuous=${st.supportsContinuousReadingMode} '
        'split=${st.showSplitView} pageShape=${st.showPageShapeView} commentators=${st.activeCommentators.length}');

    // the scrollbar of the reading pane = the one driving this tab's list
    Finder bar() => find.byWidgetPredicate(
      (w) =>
          w is ScrollablePositionedListScrollbar &&
          identical(w.scrollController, tab.lines.itemController),
    );
    await _waitUntil(
      tester,
      () => find
          .descendant(of: bar(), matching: find.byKey(ScrollablePositionedListScrollbar.thumbKey))
          .evaluate()
          .isNotEmpty,
      timeout: const Duration(seconds: 60),
    );
    Rect thumbRect() => tester.getRect(find
        .descendant(of: bar(), matching: find.byKey(ScrollablePositionedListScrollbar.thumbKey))
        .first);
    Rect trackRect() => tester.getRect(find
        .descendant(of: bar(), matching: find.byKey(ScrollablePositionedListScrollbar.trackKey))
        .first);
    Rect paneRect() => tester.getRect(bar().first);
    ScrollPosition pos() => tab.lines.itemController.scrollController!.position;

    String where() {
      st = tab.bloc.state as TextBookLoaded;
      final positions = tab.lines.positionsListener.itemPositions.value
          .where((p) => p.itemTrailingEdge > 0 && p.itemLeadingEdge < 1)
          .toList()
        ..sort((a, b) => a.index.compareTo(b.index));
      if (positions.isEmpty) return 'firstItem=- ';
      final item = positions.first.index;
      final layout = readingLayoutOf(st);
      final line = layout.firstLineOf(item);
      return 'firstItem=$item line=$line heRef="${readingScrollbarLabel(st, item)}" '
          'items=${layout.itemCount}';
    }

    final rows = <String>[];
    String state(String step) {
      final p = pos();
      final s = '$step: ${where()} offset=${p.pixels.toStringAsFixed(0)} '
          'max=${p.maxScrollExtent.toStringAsFixed(0)} viewport=${p.viewportDimension.toStringAsFixed(0)} '
          'thumb=${_r(thumbRect())} track=${_r(trackRect())}';
      rows.add(s);
      return s;
    }

    // window client area on the X screen
    final wid = (await _sh(['xdotool', 'search', '--onlyvisible', '--classname', 'otzaria'])).split('\n').last.trim();
    final info = await _sh(['xwininfo', '-id', wid]);
    int field(String k) => int.parse(RegExp('$k:\\s+(-?\\d+)').firstMatch(info)!.group(1)!);
    final ax = field('Absolute upper-left X'), ay = field('Absolute upper-left Y');
    final ww = field('Width'), wh = field('Height');
    final size = await windowManager.getSize();
    final view = tester.view;
    _note('x window id=$wid client=${ww}x$wh+$ax+$ay windowManager=${size.width.round()}x${size.height.round()} '
        'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}');
    _note('pane=${_r(paneRect())} track=${_r(trackRect())} thumb=${_r(thumbRect())}');
    _note('pre-record nav=${_navLabels()} ${_noise()}');

    Future<void> handshake(String name, String content) async {
      File('$_dir/ready_$name.txt').writeAsStringSync(content);
      await _waitUntil(
        tester,
        () => File('$_dir/done_$name.txt').existsSync(),
        timeout: const Duration(seconds: 90),
      );
    }

    // real X mouse input
    binding.shouldPropagateDevicePointerEvents = true;
    final jumps = <double>[];
    var last = pos().pixels;
    void onScroll() {
      final p = pos().pixels;
      if ((p - last).abs() > 0.01) jumps.add(p - last);
      last = p;
    }

    pos().addListener(onScroll);

    Future<void> drag(String step, double dy, int steps, int msBetween) async {
      jumps.clear();
      last = pos().pixels;
      final t = thumbRect();
      final x = ax + t.center.dx.round();
      final y0 = ay + t.center.dy.round();
      final per = dy / steps;
      final args = <String>['mousemove', '$x', '$y0', 'sleep', '0.2', 'mousedown', '1', 'sleep', '0.1'];
      for (var i = 1; i <= steps; i++) {
        args.addAll(['mousemove', '$x', '${(y0 + per * i).round()}', 'sleep', (msBetween / 1000).toString()]);
      }
      args.addAll(['sleep', '0.1', 'mouseup', '1']);
      _note('$step: xdotool drag from ($x,$y0) by ${dy.round()} px in $steps steps, ${msBetween}ms apart');
      final r = await Process.start('xdotool', args);
      final code = await r.exitCode;
      await _pumpFor(tester, const Duration(milliseconds: 300));
      final maxJump = jumps.isEmpty ? 0 : jumps.map((e) => e.abs()).reduce(math.max);
      final total = jumps.fold<double>(0, (a, b) => a + b);
      _note('$step: xdotool rc=$code scrollUpdates=${jumps.length} total=${total.toStringAsFixed(0)}px '
          'maxSingleJump=${maxJump.toStringAsFixed(0)}px perDragPx=${(total / dy).toStringAsFixed(1)}');
      rows.add('$step: scrollUpdates=${jumps.length} totalMoved=${total.toStringAsFixed(0)}px '
          'maxSingleJump=${maxJump.toStringAsFixed(0)}px movedPerDragPx=${(total / dy).toStringAsFixed(1)}');
    }

    // move the X pointer away from the pane first (no hover label)
    await _sh(['xdotool', 'mousemove', '${ax + 640}', '${ay + 400}']);
    await _pumpFor(tester, const Duration(seconds: 1));
    _note(state('start'));

    await handshake('rec_start', '$ww $wh $ax $ay');
    await _pumpFor(tester, const Duration(seconds: 1));

    await drag('step1 slow down 60px', 60, 30, 50);
    await _pumpFor(tester, const Duration(milliseconds: 700));
    _note(state('after step1'));
    _note('pre-shot step1 ${_noise()}');
    await handshake('step1', 'step1');

    await drag('step2 fast down 250px', 250, 10, 20);
    await _pumpFor(tester, const Duration(milliseconds: 700));
    _note(state('after step2'));

    await drag('step3 slow up 30px', -30, 15, 50);
    await _pumpFor(tester, const Duration(milliseconds: 700));
    _note(state('after step3'));

    final tr = trackRect();
    final th = thumbRect();
    var cy = tr.bottom - 20;
    if (cy >= th.top && cy <= th.bottom) cy = th.top - 20;
    final cx = ax + tr.center.dx.round();
    _note('step4: xdotool click on track at ($cx,${(ay + cy).round()}) window y=${cy.round()} '
        'track=${_r(tr)} thumb=${_r(th)}');
    jumps.clear();
    await _sh(['xdotool', 'mousemove', '$cx', '${(ay + cy).round()}', 'sleep', '0.3', 'click', '1']);
    await _pumpFor(tester, const Duration(milliseconds: 300));
    // pointer off the track so the hover label disappears
    await _sh(['xdotool', 'mousemove', '${ax + 640}', '${ay + 400}']);
    await _pumpFor(tester, const Duration(milliseconds: 1200));
    _note(state('after step4 click'));
    _note('end ${_noise()} nav=${_navLabels()}');

    await handshake('rec_stop', 'stop');
    pos().removeListener(onScroll);
    binding.shouldPropagateDevicePointerEvents = false;
    _note('TABLE');
    for (final r in rows) {
      _note('| $r');
    }
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
