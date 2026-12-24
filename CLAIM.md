claim: qa-btn-click300
time: 2026-12-24T12:47:08Z
worker: 99-U8
what: continue QA of perf/first-click-now-btn-click300 from HANDOVER 14:45 in notes/btn-click300-qa.md
instructions: QA.md + notes/btn-click300-qa.md + notes/btn.md section 0/11
wip: wip/qa-btn-click300 3ca397146 (branch head 81ea22d74 already holds both corrections)
done so far:
- read notes; reviewing _waitingCount
- running: setup_linux_probe_env.sh + fetch_real_library.sh --with-index (worktrees /home/user/w/br, /home/user/w/dev with probe files from perf/action-probe-btn 68c650bb3)
next: builds of probe binary (br then dev) running via /home/user/w/build.sh; then weak --runs 3 each side with click300_test.dart (to be pushed to wip/qa-btn-click300); new test test/widgets/misc/first_tap_now_test.dart (_waitingCount) written; merge dev cd5783445 + all PRs >=7800 clean (only 8046 touches, clean)
