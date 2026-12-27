# alternating launches; each launch = 1 cold + 5 warm opens
declare -A SHA=([abc]=1640697902 [ab]=b282303623 [a]=e0a7b4edf4 [base]=e74bf35cb5)
for r in 1 2 3 4; do
  sides="abc dev"; [ $r -le 2 ] && sides="abc dev a ab"; [ $r -eq 1 ] && sides="abc dev a ab base"
  for side in $sides; do
    if [ $side = dev ]; then dir=/tmp/w/dev; else dir=/tmp/w/br; git -C /tmp/w/br checkout -q ${SHA[$side]}; fi
    echo "$(date -u +%T) start ${side}$r" >> /tmp/w/series.log
    bash /tmp/w/run.sh $dir ${side}r$r 6
    echo "$(date -u +%T) end ${side}$r $(tail -1 /tmp/w/drive_${side}r$r.log)" >> /tmp/w/series.log
  done
done
echo SERIESDONE >> /tmp/w/series.log
