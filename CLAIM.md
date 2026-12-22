claim fix-7777z
started: 2026-12-22T16:56:58Z
worker: 99-U7
instructions: WORKER.md + FIX.md + notes/DIG22.md + notes/in/<N>.md
wip: wip/fix-7777z (none yet)
next: read notes
heartbeat: 2026-12-22T16:59:15Z
findings so far:
- reporter (mail 19.12): slow ONLY when opening books, official library; built from 3236204-coder/otzaria releases.
- that fork's workflow build-windows-personal.yml (since 3da1b2761, 3.12; state of d94770330 at 8.12): flutter build windows --release, Flutter 3.50.1 via setup-flutter + patched-flutter-engine, throws unless flutter_windows.dll sha == PATCHED_FLUTTER_DLL_SHA256 -> reporter's build = RELEASE + the PATCHED engine (7777-fix hypothesis b 'stock engine' refuted).
plan: Linux profile/release builds of 0.9.98.3 (f6921637a, 3.47.7) / bb9980872 (3.47.9) / cb75f8faa / 37b9a7e8e / dev, measure open with Impeller AND with Skia (FLUTTER_ENGINE_SWITCHES enable-impeller=false), since Windows uses Skia.
setup running in /root/w (apt, flutter 3.50.1+3.47.7 in /opt/fl-*, library v41).
next: build + run perf harness (prbody/7777-fix perf_7777_test.dart)
