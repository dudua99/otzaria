run(){ side=$1; r=$2; if [ $side = dev ]; then dir=/tmp/w/dev; else dir=/tmp/w/br; git -C /tmp/w/br checkout -q $3; fi
  echo "$(date -u +%T) start ${side}$r" >> /tmp/w/series.log
  bash /tmp/w/run.sh $dir ${side}r$r 6
  echo "$(date -u +%T) end ${side}$r $(tail -1 /tmp/w/drive_${side}r$r.log)" >> /tmp/w/series.log; }
for r in 2 3 4; do run abc $r 1640697902; run dev $r; done
run base 1 e74bf35cb5
echo SERIESDONE >> /tmp/w/series.log
