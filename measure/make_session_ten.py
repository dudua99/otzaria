import json, sqlite3, sys, time
# usage: make_session_ten.py <user_state.db> [tabs-in-window1 (default 10)]
db = sqlite3.connect(sys.argv[1])
n = int(sys.argv[2]) if len(sys.argv) > 2 else 10
def book(t, c=(), **kw):
    d = {'type': 'TextBookTab', 'title': t, 'initalIndex': 0, 'commentators': list(c),
         'splitedView': False, 'showLeftPane': False, 'isPinned': False}
    d.update(kw); return d
com = ['רש"י על בראשית', 'אבן עזרא על בראשית', 'רמב"ן על בראשית']
w1 = [
  book('בראשית', com),
  book('שמות'),
  book('ברכות', showPageShapeView=True),
  {'type': 'PdfBookTab', 'path': '/root/test.pdf', 'pageNumber': 1, 'showLeftPane': False, 'isPinned': False,
   'book': {'type': 'PdfBook', 'title': 'test', 'path': '/root/test.pdf', 'id': None}},
  {'type': 'SearchingTabWindow', 'title': 'חיפוש', 'searchText': 'שבת', 'negativeSearchText': '',
   'autoRunInitialSearch': False, 'isPinned': False},
  {'type': 'ToolTab', 'toolId': 'builtin.calendar', 'title': 'לוח שנה', 'isPinned': False,
   'instanceId': 'cal-idle-1', 'allowMultipleInstances': False},
  book('משנה ברורה'),
  book('ויקרא', com[:1]),
  book('שבת'),
  book('דברים'),
][:n]
w2 = [book('במדבר'), book('בראשית', com[:2])]
db.execute('delete from window_sessions')
for slot, tabs in ((1, w1), (2, w2)):
    db.execute('insert into window_sessions(slot,tabs_json,current_index,active_workspace_id,bounds_json,updated_at) values(?,?,?,?,?,?)',
               (slot, json.dumps(tabs, ensure_ascii=False), 0, None, None, int(time.time()*1000)))
db.commit()
print('after', db.execute('select slot, current_index, length(tabs_json) from window_sessions').fetchall())
