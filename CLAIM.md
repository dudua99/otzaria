claim qa-crash8447
started: 2026-12-29T15:45:58Z
worker: 99-U8
instructions: QA.md + notes/crash29.md section crash8447 + prbody/crash8447-fix
branch: dudua99/flutter_inappwebview fix/engine-teardown-messenger-8447 @ 083f5a886
next: read fix
heartbeat: 2026-12-29T15:49:03Z
done so far:
- read fix diff 083f5a886: all registrar->messenger() uses replaced by plugin->messenger; member order ok (messenger outlives managers)
- pushed tmp workflow dudua99/otzaria tmp/qa-crash8447-1798559332 (.github/workflows/qa8447.yml): Flutter 3.50.1, variants plain/dispose(handler removed on normal close via MissingPluginException probe)/headless/listener, base 7db7001 vs fix 083f5a886, + native ctest
next: read run results (gh api repos/dudua99/otzaria/actions/runs?branch=...), write prbody/crash8447-qa; delete tmp branch (may be blocked)
done: prbody/crash8447-qa 4321bbf2962b6a53ac7625cf389df6476f6c2ea2 (2026-12-29T16:11:40Z) READY, no new commits
