#!/bin/bash
until grep -q SERIES_DONE /tmp/w/mw/series.txt 2>/dev/null; do sleep 10; done
mkdir -p /tmp/w/mi; /tmp/w/bin/keeplogs.sh /tmp/w/mi &
WARM=0 /tmp/w/bin/series0.sh /tmp/w/mi -1 1 300
echo CHAIN_DONE > /tmp/w/chain.done
