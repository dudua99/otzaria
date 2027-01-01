import sqlite3, json, sys
db = sqlite3.connect(sys.argv[1])
for slot, cur, tabs, bounds in db.execute("select slot, current_index, tabs_json, bounds_json from window_sessions order by slot"):
    t = json.loads(tabs or "[]")
    print(f"  SESSION slot={slot} current={cur} n={len(t)} tabs={[x.get('title') for x in t]} bounds={bounds}")
