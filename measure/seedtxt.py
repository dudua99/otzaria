import sqlite3,json,time,sys
cur=int(sys.argv[1]) if len(sys.argv)>1 else 0
def txt(title,idx): return {'type':'TextBookTab','title':title,'initalIndex':idx,'showLeftPane':False}
tabs=[txt('בראשית',20),txt('ברכות',300),txt('משנה ברורה',500),txt('מסילת ישרים',40)]
c=sqlite3.connect('/root/.local/share/otzaria/databases/user_state.db')
c.execute("update window_sessions set tabs_json=?, current_index=?, bounds_json=?, updated_at=? where slot=1",(json.dumps(tabs,ensure_ascii=False),cur,json.dumps({"left":0,"top":0,"width":1920,"height":1032,"dpr":1,"maximized":False}),int(time.time()*1000)))
c.commit(); print('seeded',c.execute('select slot,current_index,length(tabs_json) from window_sessions').fetchall())
