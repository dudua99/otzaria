claim qa-idxfiles8533 at 2026-12-30T14:12:44Z by worker 99-U8: independent QA of fix/index-size-8533 @ 0fd39578d
heartbeat 2026-12-30T14:26:02Z
instructions: QA.md + notes/pal30.md (idxsize8533)
done so far:
- fail-before verified (dev fails, branch passes) for remove_foreign_index_test
- gap found: book order files left by an earlier dev build (marks already gone) stayed forever; test 73a298cac, fix 19fa00f31 pushed to fix/index-size-8533 (deletion in removeForeignIndex only; lostLibraryIndex unchanged)
next: test/search/seforim/ branch vs base counts, library_index_life failures, merge-tree vs dev + open PRs, write prbody/idxfiles8533-qa
done: prbody/idxfiles8533-qa 724c4d1e1 (branch head 19fa00f31) 2026-12-30T14:30:06Z
