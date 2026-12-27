#!/bin/bash
# usage: htrun.sh <bundle> <outprefix> [weak]
B=$1; O=$2; W=${3:-}
. /opt/otzaria-probe-env.sh
export LANG=he_IL.UTF-8 LC_ALL=he_IL.UTF-8
R=$(mktemp -d /home/user/m/htroot.XXXX)
ln -s /root/.cache/otzaria-real-library/v44-20261218123905/books $R/books
export HT_ROOT=$R HT_OUT=$O HT_PDFS=${HT_PDFS-/home/user/m/pdf/gemara.pdf,/home/user/m/pdf/gemara2.pdf}
rm -f $O.ack
pre=""; [ "$W" = weak ] && pre="taskset -c 0"
xvfb-run -a -s "-screen 0 1280x800x24" dbus-run-session -- bash -c "python3 /home/user/m/hthost.py $O.log $O.mem & timeout 1500 $pre $B/otzaria > $O.log 2>&1; echo exit \$? >> $O.log; sleep 2"
rm -rf $R
