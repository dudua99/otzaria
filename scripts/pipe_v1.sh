#!/bin/bash
cd /home/user/work
if [ ! -f done.v1 ]; then echo "##### v1-full $(date -u +%FT%TZ)"; bash run.sh v1 full > v1.log 2>&1 && touch done.v1 || { echo FAIL v1; exit 1; }; fi
echo V1-DONE $(date -u +%FT%TZ)
