#!/usr/bin/env python3
# usage: seed.py <layout regularView|bookView> <pdfPage> [current_index] [savedZoom]
import sqlite3,json,sys,time
layout=sys.argv[1]; page=int(sys.argv[2]); cur=int(sys.argv[3]) if len(sys.argv)>3 else 4
zoom=float(sys.argv[4]) if len(sys.argv)>4 and sys.argv[4]!='-' else None
T='/root/.local/share/otzaria/books/תלמוד בבלי/'
def pdf(name,p):
    d={'type':'PdfBookTab','path':T+name+'.pdf','pageNumber':p,'showLeftPane':False,'isPinned':False,'savedLayoutMode':layout}
    if zoom: d['savedZoom']=zoom
    return d
def txt(title,idx): return {'type':'TextBookTab','title':title,'initalIndex':idx,'showLeftPane':False}
tabs=[txt('בראשית',20),txt('ברכות',300),txt('משנה ברורה',500),txt('מסילת ישרים',40),pdf('פסחים',page),pdf('עירובין',30)]
c=sqlite3.connect('/root/.local/share/otzaria/databases/user_state.db')
c.execute("update window_sessions set tabs_json=?, current_index=?, bounds_json=?, updated_at=? where slot=1",(json.dumps(tabs,ensure_ascii=False),cur,json.dumps({"left":0,"top":0,"width":1920,"height":1032,"dpr":1,"maximized":False}),int(time.time()*1000)))
c.commit(); print('seeded',layout,page,cur,zoom,c.execute('select slot,current_index,length(tabs_json) from window_sessions').fetchall())
