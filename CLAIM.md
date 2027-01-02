claim: 2027-01-02T00:13:04Z worker 00-B
will do: updopen0102 bug per FIX.md + notes/jan01.md section updopen0102
instructions: FIX.md + notes/jan01.md#updopen0102
wip: wip/fix-updopen0102 (none yet)
next: read spec, reproduce
heartbeat: 2027-01-02T00:19:23Z
done so far:
- read notes/jan01.md#updopen0102 + prbody/openupd0101-fix; real-app harness = wip/fix-speed89 measure89/ (s89_test.dart, mirror patch-v44-v45)
- env setup + v44 DB download running in /tmp/w (mysetup.sh, mydata.sh) — container-local
- design: text_book_screen _userBookChangedByLibraryReload -> also official books in changedBooksToIndex; second window: LibraryChangedInOtherWindow path never sees changed books -> static refresh stream in LibraryBloc
next: failing widget test in test/text_book/view/text_book_screen_user_book_reload_test.dart, then fix, then real app run
