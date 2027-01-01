import json, sqlite3, sys, time
# usage: make_session3.py <user_state.db> <current index: 0 book, 1 pdf, 2 calendar>
db = sqlite3.connect(sys.argv[1]); cur = int(sys.argv[2])
com = ['רש"י על בראשית', 'אבן עזרא על בראשית', 'רמב"ן על בראשית']
tabs = [
  {'type': 'TextBookTab', 'title': 'בראשית', 'initalIndex': 0, 'commentators': com,
   'splitedView': False, 'showLeftPane': False, 'isPinned': False},
  {'type': 'PdfBookTab', 'path': '/root/test.pdf', 'pageNumber': 1, 'showLeftPane': False, 'isPinned': False,
   'book': {'type': 'PdfBook', 'title': 'test', 'path': '/root/test.pdf', 'id': None}},
  {'type': 'ToolTab', 'toolId': 'builtin.calendar', 'title': 'לוח שנה', 'isPinned': False,
   'instanceId': 'cal-idle-1', 'allowMultipleInstances': False},
]
print('before', db.execute('select slot, length(tabs_json) from window_sessions').fetchall())
db.execute('delete from window_sessions')
db.execute('insert into window_sessions(slot,tabs_json,current_index,active_workspace_id,bounds_json,updated_at) values(?,?,?,?,?,?)',
           (1, json.dumps(tabs, ensure_ascii=False), cur, None, None, int(time.time()*1000)))
db.commit()
print('after', db.execute('select slot, current_index, length(tabs_json) from window_sessions').fetchall())
