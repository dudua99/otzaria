# alternate after/before launches
cd /home/user/otzaria
for round in A B C; do
  for side in after before; do
    if [ $side = after ]; then git checkout -q e74bf35cb; else git checkout -q 29ee380c6; fi
    bash /tmp/w/run.sh ${side}$round 6
  done
done
echo SERIESDONE > /tmp/w/series.done
