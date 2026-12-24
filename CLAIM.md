claim: qa-btn-click300
time: 2026-12-24T12:47:08Z
worker: 99-U8
what: continue QA of perf/first-click-now-btn-click300 from HANDOVER 14:45 in notes/btn-click300-qa.md
instructions: QA.md + notes/btn-click300-qa.md + notes/btn.md section 0/11
wip: wip/qa-btn-click300 3ca397146 (branch head 81ea22d74 already holds both corrections)
done so far:
- read notes; reviewing _waitingCount
- running: setup_linux_probe_env.sh + fetch_real_library.sh --with-index (worktrees /home/user/w/br, /home/user/w/dev with probe files from perf/action-probe-btn 68c650bb3)
next: handover items (1) xdotool 50 double clicks, (2) weak probe dev/branch 3 launches, (3) _waitingCount test, (4) merge dev cd5783445, (5) prbody/btn-click300-qa
