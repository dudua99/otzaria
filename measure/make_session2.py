import json, sqlite3, sys, time
db = sqlite3.connect(sys.argv[1]); scen = sys.argv[2]
book = lambda t, c=(): {'type': 'TextBookTab', 'title': t, 'initalIndex': 0, 'commentators': list(c),
                        'splitedView': False, 'showLeftPane': False, 'isPinned': False}
com = ['רש"י על בראשית', 'אבן עזרא על בראשית', 'רמב"ן על בראשית']
pdf = {'type': 'PdfBookTab', 'path': '/root/test.pdf', 'pageNumber': 1, 'showLeftPane': False, 'isPinned': False,
       'book': {'type': 'PdfBook', 'title': 'test', 'path': '/root/test.pdf', 'id': None}}
search = {'type': 'SearchingTabWindow', 'title': 'חיפוש', 'searchText': 'שבת', 'negativeSearchText': '',
          'autoRunInitialSearch': False, 'isPinned': False}
sessions = {
  'book': {1: [book('בראשית', com)]},
  'pdf': {1: [pdf]},
  'search': {1: [search]},
  'two': {1: [book('בראשית', com)], 2: [book('שמות')]},
}[scen]
print('before', db.execute('select slot, length(tabs_json) from window_sessions').fetchall())
db.execute('delete from window_sessions')
for slot, tabs in sessions.items():
    db.execute('insert into window_sessions(slot,tabs_json,current_index,active_workspace_id,bounds_json,updated_at) values(?,?,?,?,?,?)',
               (slot, json.dumps(tabs, ensure_ascii=False), 0, None, None, int(time.time()*1000)))
db.commit()
print('after', db.execute('select slot, length(tabs_json) from window_sessions').fetchall())
