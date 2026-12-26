cd /home/user
for i in 1 2 3 4 5; do
  for side in before after; do
    w=bw; [ $side = before ] && w=bwb
    out=/home/user/bwres/$side-normal-$i.tsv
    [ -s "$out" ] && continue
    bash /home/user/$w/tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/widgets_test.dart \
      --cpu normal --data real --runs 1 --warm 2 --count-builds --no-build --out "$out" > /home/user/bwres/$side-normal-$i.log 2>&1
    echo "$(date -u +%T) $side $i exit $?" >> /home/user/bwres/runs.status
    # push each finished result to wip
    cd /home/user/bwres && git add -A . && git commit -qm "normal $side $i" && git push -q origin HEAD:refs/heads/wip/fix-btn-widgets2; cd /home/user
  done
done
echo ALLDONE >> /home/user/bwres/runs.status
