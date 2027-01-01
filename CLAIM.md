claim fix-oldvecshots0101
start: 2027-01-01T23:08:06Z
worker: 00-B
instructions: FIX.md step 8 + notes/linuxshots/SHOTS.md + notes/jan01.md section oldvecshots0101
wip: -
done so far: -
next: read notes, build linux app
heartbeat: 2027-01-01T23:11:16Z
done so far: linux build env (apt, clang-14, WPE 2.48.7 + lunar libs + libjpeg62) OK; tiny real OXV set made with SeforimSemanticSearch df78f24 segment_set tests (v29 base install) at /tmp/w/oxv (44K, gen-000001)
next: harness shots_oldvec_main.dart (settings card + smart search panel, he/en; #8740 panels en), build dev + after
heartbeat: 2027-01-01T23:15:06Z
running: /tmp/w/run.sh vec before (flutter test -d linux, first linux build, dev d568bacbf); library v44 seforim.db in ~/.local/share/otzaria/books; OXV set in ~/.local/share/otzaria/vectors
next: run en before; then after builds (fix/old-vectors-text-0101 @ cee440ad6; 8740 commits cherry-picked on dev as local en-after)
heartbeat: 2027-01-01T23:30:09Z (loop)
done: prbody/oldvecshots0101-fix 68651c653 (2027-01-01T23:35:05Z); shots qa-shots/oldvectors0101-real a092cb490, qa-shots/enrest0101-real 75b54e4d0
