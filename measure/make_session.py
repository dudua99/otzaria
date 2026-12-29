import json, sqlite3, sys, time
db = sqlite3.connect(sys.argv[1])
titles = ['בראשית','שמות','ויקרא','תהילים','ישעיהו','ברכות','שבת','עירובין','פסחים','בבא מציעא',
          'משנה תורה, הלכות שבת','שולחן ערוך, אורח חיים','משנה ברורה','רש"י על בראשית','ספר החינוך']
tabs = [{'type': 'TextBookTab', 'title': t, 'initalIndex': 0, 'commentators': [], 'splitedView': False,
         'showLeftPane': False, 'isPinned': False} for t in titles]
rows = db.execute('select slot, current_index, length(tabs_json) from window_sessions').fetchall()
print('before', rows)
slot = rows[0][0] if rows else 0
db.execute('insert or replace into window_sessions(slot,tabs_json,current_index,active_workspace_id,bounds_json,updated_at) values(?,?,?,?,?,?)',
           (slot, json.dumps(tabs, ensure_ascii=False), 0, None, None, int(time.time()*1000)))
db.commit()
print('after', db.execute('select slot, current_index, length(tabs_json) from window_sessions').fetchall())
