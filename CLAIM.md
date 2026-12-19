claim qa-6965g by worker 00-B at 2026-12-19T17:23:25Z
task: QA per QA.md of prbody/6965g-fix (branch fix/plugin-blocked-website-message-6965g @ 73f467e0da)
wip: wip/qa-6965g (QA fix commits go to the fix branch itself)
instructions: QA.md + notes/6965*.md + QUEUE line 6965g
done so far: (none)
next: setup flutter 3.50.1, fetch branch, verify test fails on dev
2026-12-19T17:27:04Z progress
done so far: flutter 3.50.1 at /home/user/flutter; branch head 73f467e0d checked out as 'qa' in /home/user/otzaria. Finding under review: on Windows the fork maps a failed NavigationCompleted with HttpStatusCode<400 (204) to onReceivedError(url=webView Source=plugin asset page, isForMainFrame=true) -> PluginTabPage sets _hasError (error screen). dev's 403 goes to onReceivedHttpError (ignored).
next: fail-on-dev check, related suite branch vs base, decide on finding
2026-12-19T17:32:44Z progress
done so far: analyze/format clean on 5 touched files; merge-tree vs upstream/dev 13c2e9f95 clean. Finding (likely NOT READY): 204 on a Windows navigation aborts it (Chromium ERR_ABORTED) -> WebView2 NavigationCompleted IsSuccess=false, status<400 -> fork calls onReceivedError(url=get_Source()=plugin asset page, isForMainFrame=true) -> PluginTabPage onReceivedError sets _hasError ('שגיאה בטעינת הקובץ' replaces WebView; existing test 'כשל ... במסגרת ראשית true'). dev's 403 commits -> onReceivedHttpError (ignored).
running: related suite (52 files from /tmp/suite.txt = test/plugins/view/* + importers of the 4 lib files) branch then base, logs /home/user/qalogs/*.log; rerun: flutter test -j 1 <files>
next: collect counts, write prbody/6965g-qa NOT READY + WINDOWS-LOCAL-CHECK
2026-12-19T17:52:06Z done: prbody/6965g-qa 046f9080c143f6fef49078c315a2cc232bd75fab (NOT READY: Windows 204 -> onReceivedError -> plugin error screen risk; WINDOWS-LOCAL-CHECK)
next: none
