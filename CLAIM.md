claim: 2027-01-01T12:13:18Z worker 00-B
what: hist0101 check (history entry after workspace switch gets the previous workspace) - no code
instructions: FIX.md + notes/jan01.md section hist0101 + prbody/speed72-fix TABLE.tsv line 4
wip: wip/fix-hist0101 (not yet)
done so far: -
next: read prbody/speed72-fix TABLE.tsv, setup flutter, test with real blocs
heartbeat: 2027-01-01T12:32:33Z
wip: wip/fix-hist0101 969e6aad0 (test/zz_hist0101/workspace_switch_history_tag_test.dart, real TabsBloc+WorkspaceBloc+HistoryBloc/SQLite, app listeners copied)
done so far: code read: cloned target tabs -> only SearchingTab/SemanticSearchTab/PdfCommentatorsTab capture at switch (text/PDF need loaded bloc/ready controller)
setup note: apt-get install libgtk-3-dev needed (super_native_extensions)
next: run flutter test -j 1 test/zz_hist0101/, then git log -S for since-when
done: prbody/hist0101-fix 6f9c19d76 (2027-01-01T12:39:30Z)
