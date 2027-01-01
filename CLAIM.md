claim: fix-pdfctrlc0101 by worker 00-C, started 2027-01-01T22:09Z
instructions: WORKER.md + FIX.md + notes/jan01.md section pdfctrlc0101
wip: wip/fix-pdfctrlc0101 c36a70f6d (harness integration_test/wpdfctrl, workflow .github/workflows/tmp_pdfctrlc0101.yml)
done so far:
- harness: SendInput with scan codes (MapVirtualKeyW), HardwareKeyboard log of every key, Ctrl+F control first, Ctrl+C old (keybd_event scan 0) vs new, Ctrl+P
- pushed tmp/pdfctrlc0101-run1 at 22:11Z (windows-latest, 75 min limit); results go to tmp/pdfctrlc0101-out-<run_id>
next: wait for the run, read log.txt from the out branch, write prbody/pdfctrlc0101-fix; re-run: push wip head to tmp/pdfctrlc0101-runN
heartbeat: 2027-01-01T22:11:37Z

done: prbody/pdfctrlc0101-fix e047f7c (2027-01-01T22:30:03Z)
