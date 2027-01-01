claim: idxtime0101 by worker 00-E at 2027-01-01T19:36:04Z
instructions: WORKER.md + notes/jan01.md section idxtime0101 (+ prbody/firstup0101-fix TABLE/BODY)
done so far: -
next: read firstup0101 data, measure index build old vs new on same machine
progress 2027-01-01T19:49:15Z:
wip: wip/fix-idxtime0101 49720fc
done so far:
- library v41 (sha ok) in /tmp/lib41; harness test/zz_idx/idx_time_test.dart on dev 0f5df3b1c (LibraryIndexJob.start, real engine, LD_LIBRARY_PATH with libzstd as libzstandard_linux_plugin.so)
- normal mode (economy=false), 4 CPUs: indexing 452 s + merge 115 s = 567 s (normal.tsv)
- code: automatic -> economy when cpu<=4 (indexing_resource_policy.dart, #6187); economy in the job = background thread + _rest(_work.elapsed) before each book (library_index_job.dart, #8213) = sleeps as long as it works
next: economy run running (/tmp/idx/econ.sh, ~25 min), then reading-only timing, then prbody/idxtime0101-fix
heartbeat: 2027-01-01T20:04:17Z (loop: economy index build /tmp/idx/econ.sh)
done: prbody/idxtime0101-fix a6fbc74fb (2027-01-01T20:09:27Z)
