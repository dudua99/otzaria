bash /tmp/w/measure.sh dev1 IDXW_DEV=1
bash /tmp/w/measure.sh fix1
bash /tmp/w/measure.sh devmin IDXW_DEV=1 MIN=1
bash /tmp/w/measure.sh fixmin MIN=1
bash /tmp/w/measure.sh dev2 IDXW_DEV=1
bash /tmp/w/measure.sh fix2
echo ALL-DONE > /tmp/w/out/all-done
