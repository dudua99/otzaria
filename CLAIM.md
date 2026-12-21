claim shots-7977
worker: 99-U1
started: 2026-12-21T20:03:48Z
instructions: notes/linuxshots/SHOTS.md + notes/linuxshots/7977.md
plan: real Linux app shots for #7977 -> qa-shots/7977-real + prbody/7977-shots

2026-12-21T20:06:14Z done so far: env setup (Flutter 3.50.1, apt), v41 DB installed. worktree /tmp/w/app (BEFORE a1ec75174, AFTER 8a8d2d90c). next: WPE SDK + libs, build, harness drives the in-book advanced search dialog (3 word-option chips) on תורת הבית הארוך line 150. empty-engine state: TBD (index installed but book not in it?)

2026-12-21T20:25:35Z heartbeat (loop): build/run in progress

2026-12-21T20:30:42Z done so far: env+build OK; empty-engine state = deleted the book's docs (id:3920) from the local v41 index copy (backup /tmp/w/index.full.bak, local only); harness works; line 171 reproduces (reader highlights 7 ועירוי, list 3 bare lines). next: final BEFORE run a1ec75174, then AFTER 8a8d2d90c, push qa-shots/7977-real + prbody/7977-shots

2026-12-21T20:40:28Z done: prbody/7977-shots d4a48af42a7cc8eca716030683ff7532196c1cde ; qa-shots/7977-real e733d4cd4

2026-12-21T20:40:38Z heartbeat (loop): build/run in progress

2026-12-21T20:49:34Z x

2026-12-21T20:49:44Z done: prbody/7977-shots d4a48af42 ; qa-shots/7977-real e733d4cd4 (previous 'x' line was a stray heartbeat)

2026-12-21T21:09:09Z x

2026-12-21T21:09:22Z done: prbody/7977-shots d4a48af42 ; qa-shots/7977-real e733d4cd4 (stray 'x' heartbeat lines above are noise)
