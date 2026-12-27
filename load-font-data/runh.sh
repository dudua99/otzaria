#!/bin/bash
cd /home/user/m
for i in 1 2 3 4 5; do HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-h /home/user/m/r/h$i; done
HT_NOMARK=1 ./htrun.sh /home/user/m/bundle-h /home/user/m/r/hw1 weak
echo > /home/user/m/r/HDONE
