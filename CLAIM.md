claim qa-speed97
start: 2027-01-02T00:36:31Z
worker: 00-C
instructions: QA.md + notes/jan01.md speed97 + notes/round29.md perf29 rules + prbody/speed97-fix
wip: -
done so far: -
done so far:
- diff reviewed; new test fails on dev d568bacbf (3/3, topBar/reader 2 builds)
running: flutter test -j 1 test/text_book on /work/br (eb9db56b3) and /work/dev (+new test and rig), logs /work/qa-br.log /work/qa-dev.log
next: real-app check of focus on pane toggle (Ctrl+F, button, Esc), merge-tree, verdict
