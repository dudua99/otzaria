# run_ime.sh <label> <LANG> [extra env assignments...]
label=$1; L=$2; shift 2
. /root/w/env.sh; export DISPLAY=:99
D=$HOME/.local/share/otzaria; find $D -mindepth 1 -maxdepth 1 ! -name books ! -name index ! -name library_loaded.marker -exec rm -rf {} +; rm -f $D/books/seforim.db.lock; rm -rf $HOME/.local/share/org.otzaria.Otzaria $HOME/.local/share/flutter_inappwebview
rm -rf /tmp/ime7084; mkdir -p /tmp/ime7084
bash /root/h2/drive.sh $label &
env LANG=$L LC_ALL=$L LANGUAGE= "$@" timeout 300 /root/wt/dev/build/linux/x64/release/bundle/otzaria > /root/w/ime_$label.out 2>&1
wait
cp /tmp/ime7084/log.txt /root/w/ime_$label.log
