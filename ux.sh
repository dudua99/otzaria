#!/usr/bin/env bash
# ux — send ONE user action to the running Otzaria app (ux_remote_test.dart) and print what the screen shows after it.
#
#   ux dump                     compact screen list (buttons, fields, short texts)
#   ux dump text                every visible text incl. long book text (truncated)
#   ux find "<text>"            compact list filtered to nodes containing <text>
#   ux tap "<visible text>"     click the visible text (nth match: ux tap "<text>" 2)
#   ux tap '#123'               click node #123 from the last listing
#   ux tap 640,300              click a point (logical px)
#   ux dbl  ...   ux right ...  double-click / right-click (same targets as tap)
#   ux hover ...                move the mouse there and wait 1.8 s (shows tooltips => help level 1)
#   ux type "<text>"            type into the focused field (char by char)
#   ux retype "<text>"          replace the focused field's content
#   ux key ctrl+o | enter | esc | down | ctrl+shift+c ...
#   ux scroll "<target>" 360    wheel over target (positive = down, px); ux scroll center -600
#   ux drag x1,y1 x2,y2         mouse drag (e.g. select text)
#   ux clip                     print the clipboard
#   ux shot <name>              screenshot (needs shot_watch.sh running)
#   ux wait 2000 | ux resize 1280,720 | ux errors | ux quit
#   ux raw '{"op":"tap","text":"...","nth":2,"quiet":true}'
set -u
D=${UX_DIR:-/tmp/ux}
[ -f "$D/ready.txt" ] || { echo "harness not ready (no $D/ready.txt) — is the flutter test running?"; exit 2; }
id=$(date +%s%N)
python3 - "$id" "$@" > "$D/cmd.tmp" <<'EOF'
import json, re, sys
id, op, args = sys.argv[1], sys.argv[2], sys.argv[3:]
def target(s):
    if re.fullmatch(r'#\d+', s): return {'node': int(s[1:])}
    m = re.fullmatch(r'(-?\d+(?:\.\d+)?),(-?\d+(?:\.\d+)?)', s)
    if m: return {'x': float(m.group(1)), 'y': float(m.group(2))}
    if s == 'center': return {}
    return {'text': s}
c = {}
if op == 'raw':
    c = json.loads(args[0])
elif op == 'dump':
    c = {'op': 'dump'}
    if args and args[0] in ('text', 'full', 'compact'): c['mode'] = args[0]; args = args[1:]
    if args: c['filter'] = args[0]
elif op == 'find':
    c = {'op': 'dump', 'mode': 'text', 'filter': args[0] if args else ''}
elif op in ('tap', 'dbl', 'right', 'hover'):
    c = {'op': op, **target(args[0])}
    if len(args) > 1:
        if op == 'hover': c['ms'] = int(args[1])
        else: c['nth'] = int(args[1])
elif op in ('type', 'retype'):
    c = {'op': 'type', 'text': args[0] if args else '', 'clear': op == 'retype'}
elif op == 'key':
    c = {'op': 'key', 'combo': args[0]}
elif op == 'scroll':
    c = {'op': 'scroll', **target(args[0]), 'dy': float(args[1]) if len(args) > 1 else 360}
    if len(args) > 2: c['times'] = int(args[2])
elif op == 'drag':
    (x1, y1), (x2, y2) = [a.split(',') for a in args[:2]]
    c = {'op': 'drag', 'x1': float(x1), 'y1': float(y1), 'x2': float(x2), 'y2': float(y2)}
elif op == 'shot':
    c = {'op': 'shot', 'name': args[0]}
elif op == 'icons':
    c = {'op': 'icons', 'filter': args[0] if args else ''}
elif op == 'texts':
    c = {'op': 'texts', 'filter': args[0] if args else ''}
elif op == 'wait':
    c = {'op': 'wait', 'ms': int(args[0]) if args else 1000}
elif op == 'resize':
    w, h = args[0].split(','); c = {'op': 'resize', 'w': int(w), 'h': int(h)}
else:
    c = {'op': op}
c['id'] = id
print(json.dumps(c, ensure_ascii=False))
EOF
mv "$D/cmd.tmp" "$D/cmd.json"
for _ in $(seq 1 900); do
  if [ -f "$D/out_$id.txt" ]; then cat "$D/out_$id.txt"; exit 0; fi
  sleep 0.2
done
echo "TIMEOUT (180 s) waiting for the harness — check $D/session.log and the flutter test output"
exit 1
