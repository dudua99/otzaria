claim: noidx8711 by worker 00-G at 2027-01-01T11:03:24Z
instructions: WORKER.md + FIX.md + notes/jan01.md section noidx8711
plan: reproduce #8711 (red index error on first start without a library) on Xvfb, test first, root fix
next: read FIX.md, setup flutter
2027-01-01T11:07:26Z branch fix/no-index-without-library-8711 on upstream/dev 2bb43aed6
done so far: read issue (open, 0 comments, no PR); suspect hasUnindexedBooks returns true on needsLibraryBuild before any book check
next: linux build env (setup from wip/fix-shots8590 w/setup.sh), reproduce on Xvfb with empty data dir, record message + call
