#!/bin/bash
until grep -q SERIES_DONE /tmp/w/m1/series.txt 2>/dev/null; do sleep 10; done
mkdir -p /tmp/w/mw; /tmp/w/bin/keeplogs.sh /tmp/w/mw & 
/tmp/w/bin/series.sh /tmp/w/mw 40000 4
mkdir -p /tmp/w/mi; /tmp/w/bin/keeplogs.sh /tmp/w/mi &
/tmp/w/bin/series.sh /tmp/w/mi -1 1 300
echo CHAIN_DONE > /tmp/w/chain.done
