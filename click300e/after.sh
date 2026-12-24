/root/w/xdo/run.sh /root/w/wt br-normal1 normal 100; echo "brN1 $(date -u +%T)" >> /root/w/xdo/chain.progress
/root/w/xdo/run.sh /root/w/dev dev-normal1 normal 100; echo "devN1 $(date -u +%T)" >> /root/w/xdo/chain.progress
echo AFTER DONE >> /root/w/xdo/chain.progress
