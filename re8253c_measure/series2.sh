for r in 3 4; do
  for side in abc dev; do
    if [ $side = dev ]; then dir=/tmp/w/dev; else dir=/tmp/w/br; git -C /tmp/w/br checkout -q 1640697902; fi
    echo "$(date -u +%T) start ${side}$r" >> /tmp/w/series.log
    bash /tmp/w/run.sh $dir ${side}r$r 6
    echo "$(date -u +%T) end ${side}$r $(tail -1 /tmp/w/drive_${side}r$r.log)" >> /tmp/w/series.log
  done
done
echo SERIESDONE >> /tmp/w/series.log
