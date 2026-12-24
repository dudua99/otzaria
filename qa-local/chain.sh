#!/bin/bash
until grep -q INV_DONE /tmp/w/m/inv.log 2>/dev/null; do sleep 10; done
/tmp/w/bin/load.sh
/tmp/w/bin/kill9.sh
/tmp/w/bin/eq.sh
echo CHAIN_DONE > /tmp/w/m/chain.done
