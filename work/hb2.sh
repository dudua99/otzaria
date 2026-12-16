#!/bin/bash
# heartbeat for shared build: every 20 min write CLAIM.md to claim/lib-lib7315 and claim/lib-lib7317
W=/home/user/work; R=$W/claimrepo
[ -d $R ] || { git init -q $R; git -C $R remote add origin https://github.com/dudua99/otzaria; }
cd $R; git config user.name dudua99; git config user.email 99@9900.co.il; git config commit.gpgsign false
while true; do
  for K in lib7315 lib7317; do
    git fetch -q origin claim/lib-$K || continue
    git checkout -q -f --detach FETCH_HEAD
    { sed "s/^claim: .*/claim: lib-$K (shared build lib-lib7315 + lib-lib7317)/" $W/claim_base.md; echo; cat $W/claim_progress.md 2>/dev/null; echo; echo "## auto heartbeat $(date -u +%FT%TZ)"; echo "pipeline step: $(cat $W/STEP 2>/dev/null)";
      echo '```'; grep -v "^Picked up\|mismatching\|continuing with" $W/pipeline.log 2>/dev/null | tail -15 | cut -c1-220; free -g | head -2; df -h / | tail -1; echo '```'; } > CLAIM.md
    git add CLAIM.md; git commit -q -m "heartbeat lib-$K" && for i in 1 2 3 4; do git push -q origin HEAD:refs/heads/claim/lib-$K && break; sleep $((i*10)); done
  done
  [ -f $W/hb.stop ] && exit 0
  sleep 1200
done
