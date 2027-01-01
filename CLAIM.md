claim qa-speed49 2027-01-01T02:47:24Z worker 00-E
plan: independent QA per QA.md of prbody/speed49-fix (perf/results-0101 @ 4d9af8059)
instructions: WORKER.md + QA.md + notes/jan01.md speed49 + notes/btn.md section 0
progress 2027-01-01T02:56:16Z: reproduction ok (new test fails on dev 1c6c0fe91, passes on branch). diff read: anchor onWidth in performLayout only schedules a post-frame restore; same timing as LayoutBuilder builder.
running: /tmp/w/run.sh (flutter test -j 1 test/search test/semantic_search search_tools_responsive) on branch and on 23f98fdfd
next: counts, own scenarios (drag border, window resize, text wrap after width change), merge-tree vs open PRs, prbody/speed49-qa
done: prbody/speed49-qa 5900251 (2027-01-01T03:14:17Z) READY
