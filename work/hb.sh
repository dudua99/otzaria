#!/bin/bash
# heartbeat: every 20 min append auto status to CLAIM.md on claim/lib-lib7315
W=/home/user/work; R=$W/claimrepo
[ -d $R ] || git clone -q --no-checkout --single-branch -b claim/lib-lib7315 https://github.com/dudua99/otzaria $R
cd $R; git config user.name dudua99; git config user.email 99@9900.co.il; git config commit.gpgsign false
while true; do
  git fetch -q origin claim/lib-lib7315 && git reset -q --soft FETCH_HEAD 2>/dev/null; git checkout -q FETCH_HEAD -- . 2>/dev/null
  { cat $W/claim_base.md; echo; cat $W/claim_progress.md 2>/dev/null; echo; echo "## auto heartbeat $(date -u +%FT%TZ)"; echo "pipeline step: $(cat $W/STEP 2>/dev/null)";
    echo '```'; grep -v "^Picked up\|mismatching\|continuing with" $W/pipeline.log | tail -15 | cut -c1-220; free -g | head -2; df -h / | tail -1; echo '```'; } > CLAIM.md
  git add CLAIM.md; git commit -q -m "heartbeat lib-lib7315" && for i in 1 2 3 4; do git push -q origin HEAD:refs/heads/claim/lib-lib7315 && break; sleep $((i*10)); done
  [ -f $W/hb.stop ] && exit 0
  sleep 1200
done
