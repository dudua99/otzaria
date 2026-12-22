for r in "old old_s1 0" "rep rep_s1 0" "dev dev_s1 0" "old old_i1 1" "rep rep_i1 1" "dev dev_i1 1" "old old_s2 0" "rep rep_s2 0" "dev dev_s2 0"; do set -- $r; echo "$(date -u +%T) start $2" >> /root/w/seq.log; bash /root/h/run.sh $1 $2 $3; echo "$(date -u +%T) end $2 $(tail -1 /root/w/run_$2.out)" >> /root/w/seq.log; done
echo ALLDONE >> /root/w/seq.log
