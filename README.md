qa-load-links (00-G). Harness: qa_links_test.dart (rows of loadBookLinksRowsInRangeForTesting, ordered+sorted hash, official O + non-official N), qa_links_test2.dart (+ the app's _linkFromRow + mergeLinksByIdentity; needs a local hook qaLinksFromRows appended to database_library_provider.dart, never committed).
cases.tsv: 185 cases (12 heaviest by incoming links, 70 random books with incoming, 15 without; windows start/middle/end). v44 sha verified.
dev.tsv/br.tsv: raw rows -> sets equal 370/370, order of official windows differs in 112 (type interleaving only).
dev2.tsv(dev)/br3.tsv(branch+tie-break)/dev3.tsv(dev+tie-break): merged links dev vs branch (no tie-break) differ in 1 (Deut 113: 112 vs 112-113); dev+tb vs branch+tb: 0/370.
plans: plan.{app,br}.{dl=v44,dl41=v41,noidx=v41 without idx_link_type_target_line}.txt
timing: time.sh (cgroup v1 40% of 1 core = weak), tsum.py; tm.<warm|cold>.<weak>.<round>.<app|br>
