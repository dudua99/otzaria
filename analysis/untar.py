import sys, tarfile, zstandard, os
src, dest, pat = sys.argv[1], sys.argv[2], sys.argv[3:]
with open(src,'rb') as f:
    r = zstandard.ZstdDecompressor(max_window_size=2**31).stream_reader(f)
    with tarfile.open(fileobj=r, mode='r|') as t:
        for m in t:
            if pat and not any(p in m.name for p in pat):
                continue
            if m.isfile() and not m.name.startswith('/') and '..' not in m.name:
                t.extract(m, dest, filter='data')
            elif m.isdir(): pass
