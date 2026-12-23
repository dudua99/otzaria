import http.server, urllib.request, os, time, sys, threading
ROOT='/tmp/w/mirror'
UP={'central':'https://repo.maven.apache.org/maven2','plugins':'https://plugins.gradle.org/m2'}
class H(http.server.BaseHTTPRequestHandler):
    def log_message(self,*a): pass
    def fetch(self, head):
        p=self.path.split('?')[0].lstrip('/'); repo,_,rest=p.partition('/')
        if repo not in UP: self.send_response(404); self.end_headers(); return
        cache=os.path.join(ROOT,repo,rest)
        if os.path.isfile(cache):
            data=open(cache,'rb').read()
        else:
            data=None; code=404
            for i in range(6):
                try:
                    with urllib.request.urlopen(UP[repo]+'/'+rest, timeout=60) as r: data=r.read(); break
                except urllib.error.HTTPError as e:
                    code=e.code
                    if e.code not in (404,429,500,502,503,504): break
                except Exception: code=502
                time.sleep(0.5*(i+1))
            if data is None:
                self.send_response(code); self.end_headers(); return
            os.makedirs(os.path.dirname(cache),exist_ok=True)
            tmp=cache+'.%d'%threading.get_ident(); open(tmp,'wb').write(data); os.replace(tmp,cache)
        self.send_response(200); self.send_header('Content-Length',str(len(data))); self.end_headers()
        if not head: self.wfile.write(data)
    def do_GET(self): self.fetch(False)
    def do_HEAD(self): self.fetch(True)
http.server.ThreadingHTTPServer(('127.0.0.1',8765),H).serve_forever()
