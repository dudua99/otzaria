#!/bin/bash
# same as run_ledger.sh but under strace for file opens and network connects
out=$1; secs=${2:-60}
sed 's#dbus-run-session -- "${prefix\[@\]}" "$bin/otzaria"#dbus-run-session -- strace -f -tt -e trace=openat,connect,execve -o "$out/strace.txt" "$bin/otzaria"#' /home/user/work/scripts/run_ledger.sh > /home/user/work/scripts/_rs.sh
chmod +x /home/user/work/scripts/_rs.sh
/home/user/work/scripts/_rs.sh "$out" normal "$secs"
