claimed: 2026-12-21T12:57:54Z by worker 99-U1
what: QA of prbody/7927-fix
instructions: QA.md + notes/7927.md + QUEUE line
next: read VERDICT/BODY
running 2026-12-21T12:58:20Z: branch qa7927 @301bd5d3f in /root/dev, suites -> /root/s7927_br.log; base /root/basewt (dev + new test) -> /root/s7927_base.log; list /tmp/w/suite7927.txt. Review OK (only rare rule hides without filter).
progress 2026-12-21T13:12:01Z: suites branch 238/0, base 235/-3 (new tests). Real BEFORE shot ok (/root/shots/out27, harness /root/shots/shots_7927_test.dart: TextBookTab commentaryPaneOpen:true + split + tap CommentatorsFilterButton): panel=1, no message, 0 checkboxes. next: AFTER run, push qa-shots/7927-real, prbody
done: prbody/7927-qa c73d08312dc020cac8b875ef58ed4a36aa05aae7 2026-12-21T13:15:53Z (READY, no new commits; shots qa-shots/7927-real 11a6a086f828aa17750416fc6eeb3329c981d20d)
