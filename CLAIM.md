claim qa-lang8725 by worker 00-A at 2027-01-01T17:02:15Z
instructions: QA.md + notes/jan01.md section qa-lang8725
next: setup, read branch fix/installer-language-8725 @ 6cbf58809
heartbeat 2027-01-01T17:04:39Z
wip: none (QA, no code changes yet); windows run 53170331208 on tmp/qa-lang8725 (dudua99 fork)
done so far: diff read; shortcuts not translated; no ActiveLanguage use outside UI; silent update passes no /LANG
next: read windows run results, flutter test test/installer branch vs base, write prbody/lang8725-qa
interrupted: 2027-01-01T17:20:02Z the QA is finished (verdict READY, no changes to fix/installer-language-8725 @ 6cbf58809), but auto mode in this cloud run blocked publishing prbody/lang8725-qa. Windows proof: actions run 53170331208 on tmp/qa-lang8725. The branch could not be deleted (the proxy refuses the delete). It needs cleanup.
next: publish prbody/lang8725-qa. A takeover can reuse run 53170331208: stored hebrew after 0.9.98+801; dev upgrade hebrew; branch english; /LANG=hebrew wins; dev after the branch english; uninstall ok. test/installer 452/142/3 on the branch and on base; the new test fails on dev (2); merge-tree clean; only PRs 8707 and 6319 touch these files, no new conflict.
takeover: 2027-01-01T17:23:14Z from 944f31e by worker 00-B
next: verify run 53170331208 summary, write + publish prbody/lang8725-qa
done: prbody/lang8725-qa c24ffda (2027-01-01T17:24:13Z)
