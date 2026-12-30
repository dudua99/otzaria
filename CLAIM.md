claim: fix-hang8514
time: 2026-12-30T07:55:10Z
worker: 99-U7
instructions: notes/new29d.md section hang8514 + notes/hang29.md + notes/in/8514.md
plan: decode the 8514 UI stack (app.so + flutter_windows) from the CI build ci-52081562296 symbols, then decide

progress 2026-12-30T07:57:11Z
done so far:
- engine = palmoni5/flutter otzaria-3.50.1-native.2 (PDB GUID 566DEC81-E1AB-4280-938F-A1AD25DEF69E age 1 matches exactly; native.1 is 0FA329D3...)
- decoded with llvm-symbolizer (VA = 0x180000000 + off - 1): top = dart::RawMatch / IrregexpInterpreter::MatchInternal (regexp-interpreter.cc:1060) <- RegExpStatics::Interpret <- DN_RegExp_ExecuteMatch <- [18 Dart frames app.so] <- InvokeClosure <- tonic::DartMicrotaskQueue::RunMicrotasks <- RuntimeController::FlushMicrotaskQueue <- EmbedderEngine::RunTask <- TaskRunnerWindow::HandleMessage
- => a Dart RegExp running in a microtask on the UI isolate (backtracking candidate). NOT accessibility, NOT GC.
- commit 4c3b02908cee not found in any upstream branch/PR head 83xx-85xx; Dart symbols (build-id f436e35d...) only in CI artifacts (api blocked)
next: find RegExp candidates on the UI isolate in the library-update / plugin-tab paths
done: prbody/hang8514-fix 62fb8c7 (2026-12-30T08:03:00Z)
