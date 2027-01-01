import sys, os, re, csv, glob
from pypdf import PdfReader
FINALS = set('ךםןףץ')
def walk(o, lvl, out, r):
    for it in o:
        if isinstance(it, list): walk(it, lvl+1, out, r)
        else:
            t = it.title or ''
            try: pg = r.get_destination_page_number(it) + 1
            except Exception: pg = -1
            out.append((lvl, t, pg))
def reversed_word(w):
    w = re.sub(r'[^\u05d0-\u05ea]', '', w)
    return len(w) >= 2 and w[0] in FINALS
rows = []
for f in sorted(glob.glob(sys.argv[1] + '/**/*.pdf', recursive=True)):
    r = PdfReader(f)
    out = []
    try: walk(r.outline, 1, out, r)
    except Exception as e: print('ERR', f, e, file=sys.stderr)
    for lvl, t, pg in out:
        rows.append((os.path.basename(f), lvl, t, pg))
w = csv.writer(sys.stdout, delimiter='\t')
for row in rows: w.writerow(row)
