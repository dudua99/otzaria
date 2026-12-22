# drive.sh <label> <LANG value> ; types into each screen when ready
label=$1; export DISPLAY=:99
rm -rf /tmp/ime7084; mkdir -p /tmp/ime7084
for s in find search library; do
  for i in $(seq 1 600); do [ -f /tmp/ime7084/ready_$s ] && break; [ -f /tmp/ime7084/log.txt ] && grep -q finished /tmp/ime7084/log.txt && break; sleep 0.2; done
  [ -f /tmp/ime7084/ready_$s ] || continue
  W=$(xdotool getactivewindow 2>/dev/null)
  LC_ALL=C.UTF-8 xdotool type --delay 80 'שלום עולם abc' ; touch /tmp/ime7084/typed_$s
done
