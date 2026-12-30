# Local stand-in for the GitHub release of the library (shots only).
import json, os, re, sys, threading, time
from http.server import ThreadingHTTPServer, BaseHTTPRequestHandler

D = '/tmp/w/srv'
PORT = int(sys.argv[1])
RATE = float(sys.argv[2]) * 1e6  # bytes/s, shared by all connections
sums = {}
for line in open(f'{D}/sums'):
    h, n = line.split()
    sums[n] = h
TAG = 'v99-shots'
ARC = 'seforim-schema7.db.zst'
REL = f'https://github.com/Otzaria/SeforimLibrary/releases/download/{TAG}'
P0, P1 = os.path.getsize(f'{D}/p0'), os.path.getsize(f'{D}/p1')
manifest = json.dumps({
    'schemaVersion': 1, 'archive': ARC, 'size': P0 + P1, 'sha256': sums['-'],
    'parts': [
        {'name': f'{ARC}.part-000', 'size': P0, 'sha256': sums['p0']},
        {'name': f'{ARC}.part-001', 'size': P1, 'sha256': sums['p1']},
    ]}).encode()
release = json.dumps({
    'tag_name': TAG, 'prerelease': False, 'draft': False,
    'published_at': '2026-12-29T00:00:00Z',
    'assets': [
        {'name': f'{ARC}.manifest.json', 'browser_download_url': f'{REL}/{ARC}.manifest.json', 'size': len(manifest), 'state': 'uploaded', 'id': 1},
        {'name': f'{ARC}.part-000', 'browser_download_url': f'{REL}/{ARC}.part-000', 'size': P0, 'state': 'uploaded', 'id': 2},
        {'name': f'{ARC}.part-001', 'browser_download_url': f'{REL}/{ARC}.part-001', 'size': P1, 'state': 'uploaded', 'id': 3},
    ]}).encode()
files = {
    f'/github.com/Otzaria/SeforimLibrary/releases/download/{TAG}/{ARC}.part-000': 'p0',
    f'/github.com/Otzaria/SeforimLibrary/releases/download/{TAG}/{ARC}.part-001': 'p1',
    '/github.com/Otzaria/otzar-HB_catalog/releases/latest/download/otzar-HB_catalog.db.zst': 'catalog',
    '/github.com/Otzaria/SeforimMagicIndexer/releases/latest/download/lexical-v2.db': 'lexical',
}
blobs = {
    '/api.github.com/repos/Otzaria/SeforimLibrary/releases/latest': release,
    f'/github.com/Otzaria/SeforimLibrary/releases/download/{TAG}/{ARC}.manifest.json': manifest,
}
lock = threading.Lock()
budget = {'t': time.monotonic(), 'sent': 0}
LOG = open('/tmp/w/server.log', 'a', buffering=1)


def throttle(n):
    with lock:
        now = time.monotonic()
        budget['t'] = max(budget['t'], now) + n / RATE
        due = budget['t']
    d = due - time.monotonic()
    if d > 0:
        time.sleep(d)


class H(BaseHTTPRequestHandler):
    protocol_version = 'HTTP/1.1'

    def log_message(self, *a):
        pass

    def _serve(self, head):
        path = self.path.split('?')[0]
        LOG.write(f'{time.strftime("%H:%M:%S")} {self.command} {path} range={self.headers.get("Range")}\n')
        if path in blobs:
            b = blobs[path]
            self.send_response(200)
            self.send_header('Content-Type', 'application/json')
            self.send_header('Content-Length', str(len(b)))
            self.end_headers()
            if not head:
                self.wfile.write(b)
            return
        if path not in files:
            self.send_response(404)
            self.send_header('Content-Length', '0')
            self.end_headers()
            return
        fn = f'{D}/{files[path]}'
        size = os.path.getsize(fn)
        start, end = 0, size - 1
        rng = self.headers.get('Range')
        if rng:
            m = re.match(r'bytes=(\d+)-(\d*)', rng)
            start = int(m.group(1))
            if m.group(2):
                end = min(int(m.group(2)), size - 1)
            self.send_response(206)
            self.send_header('Content-Range', f'bytes {start}-{end}/{size}')
        else:
            self.send_response(200)
        self.send_header('Content-Type', 'application/octet-stream')
        self.send_header('Accept-Ranges', 'bytes')
        self.send_header('ETag', f'"{sums[files[path]][:16]}"')
        self.send_header('Last-Modified', 'Tue, 29 Dec 2026 00:00:00 GMT')
        self.send_header('Content-Length', str(end - start + 1))
        self.end_headers()
        if head:
            return
        with open(fn, 'rb') as f:
            f.seek(start)
            left = end - start + 1
            while left > 0:
                chunk = f.read(min(left, 262144))
                if not chunk:
                    break
                throttle(len(chunk))
                try:
                    self.wfile.write(chunk)
                except (BrokenPipeError, ConnectionResetError):
                    return
                left -= len(chunk)
        LOG.write(f'{time.strftime("%H:%M:%S")} done {path} {start}-{end}\n')

    def do_GET(self):
        self._serve(False)

    def do_HEAD(self):
        self._serve(True)


ThreadingHTTPServer(('127.0.0.1', PORT), H).serve_forever()
