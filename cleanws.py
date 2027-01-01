import sqlite3,json
c=sqlite3.connect('/root/.local/share/otzaria/databases/user_state.db')
c.execute('delete from window_sessions where slot>1')
r=c.execute("select payload_json from lists where key='key-workspaces'").fetchone()
ws=[w for w in json.loads(r[0]) if not str(w.get('name','')).startswith('M43-')]
c.execute("update lists set payload_json=? where key='key-workspaces'",(json.dumps(ws),)); c.commit(); print('ws left',len(ws))
