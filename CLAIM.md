claim: qa-hang8458
worker: 99-U7
time: 2026-12-29T15:52:40Z
will: independent QA of prbody/hang8458-fix (fix/syscommand-hang-diag-8458 @ 8c8ada219) per QA.md + notes/crash29.md
instructions: QA.md + notes/crash29.md section hang8458
done so far:
- diff read line by line; Dart parsers (error_log_blocks.dart, tool/src/hang_report_symbolizer.dart) unaffected by the 2 new lines
- running: real-app e2e on windows-2025, branch tmp/qa-hang8458-1798559793 (36e95e164): full debug build + exact MSVC CI step + otzaria.exe with an owned popup of another process that stops pumping, then reads errors.txt
next: read run logs (gh api repos/dudua99/otzaria/actions/runs?branch=tmp/qa-hang8458-1798559793), run related Dart tests branch vs base, write prbody/hang8458-qa
heartbeat: 2026-12-29T15:56:51Z
- run 52557916638 (36e95e164 = branch head + tmp workflow): SUCCESS. MSVC CI step 9/9 ok; full debug build ok; real otzaria.exe: plain minimize/restore x3 no hang record; owned popup of another process -> App hang record with "Last system command: SC_MINIMIZE (0xF020), 6429ms ago, still running" + "UI wait chain: thread 820 (blocked) -> SendMessage -> thread 6936 in hangpoke.exe pid 7780 (blocked)", then App hang recovered
- related Dart tests branch 65 pass 2 skip / base 65 pass 2 skip; merge-tree dev clean, 73 unmerged recent PRs no new conflict
- local QA commit aff1ac8b0 (remove unused includes) — not pushed yet, waiting for run 52559771254 (e5127bc64)
heartbeat: 2026-12-29T16:11:20Z
done: prbody/hang8458-qa 64f44d1 (READY, branch head aff1ac8b0) 2026-12-29T16:19:56Z
