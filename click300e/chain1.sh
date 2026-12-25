R=/root/w/xdo/run1.sh
$R /root/w/base c1-dev-weak weak 20; echo "c1dw $(date -u +%T)" >> /root/w/xdo/chain.progress
$R /root/w/wt2 c1-br-weak weak 20; echo "c1bw $(date -u +%T)" >> /root/w/xdo/chain.progress
$R /root/w/wt2 c1-br-normal normal 20; echo "c1bn $(date -u +%T)" >> /root/w/xdo/chain.progress
$R /root/w/base c1-dev-normal normal 20; echo "c1dn $(date -u +%T)" >> /root/w/xdo/chain.progress
echo C1 DONE >> /root/w/xdo/chain.progress
