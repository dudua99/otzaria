claim: fix-8401
time: 2026-12-29T05:06:56Z
worker: 00-W4
instructions: FIX.md + notes/new29.md (8401)
wip: wip/fix-8401 (none yet)
done so far:
- claimed
next: read notes/new29.md section 8401, recheck issue
heartbeat: 2026-12-29T05:10:15Z
done so far:
- issue open, no PR. Flutter 3.50.1 in /root/sdk/flutter, pub get ok, branch fix/arrow-endless-scroll-8401 from dev 2f553ff46 (local)
- suspects: #8036 commits 5f7ea61ed (focus to reader after InitialLinksCover = books with commentator marks), nested ProgressiveScroll (inline commentary CommentaryListBase inside combined view), stale HardwareKeyboard state
next: widget tests of KeyUp-loss paths through real ProgressiveScroll
done: prbody/8401-fix f118d4b (NOT READY / NEEDS REPORT); wip: wip/fix-8401 1d65c0769; 2026-12-29T05:14:55Z
