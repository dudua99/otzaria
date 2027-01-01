import sys
pages = int(sys.argv[2]) if len(sys.argv) > 2 else 3
objs = []
def add(s): objs.append(s); return len(objs)
font = add("<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>")
kids = []
pages_id_placeholder = len(objs) + 1 + pages * 2
for i in range(pages):
    text = f"BT /F1 36 Tf 72 700 Td (Firstup test page {i+1}) Tj ET"
    c = add(f"<< /Length {len(text)} >>\nstream\n{text}\nendstream")
    p = add(f"<< /Type /Page /Parent {pages_id_placeholder} 0 R /MediaBox [0 0 612 792] /Contents {c} 0 R /Resources << /Font << /F1 {font} 0 R >> >> >>")
    kids.append(p)
pid = add(f"<< /Type /Pages /Kids [{' '.join(f'{k} 0 R' for k in kids)}] /Count {pages} >>")
assert pid == pages_id_placeholder
cat = add(f"<< /Type /Catalog /Pages {pid} 0 R >>")
out = b"%PDF-1.4\n"; offs = []
for i, o in enumerate(objs, 1):
    offs.append(len(out)); out += f"{i} 0 obj\n{o}\nendobj\n".encode()
x = len(out)
out += f"xref\n0 {len(objs)+1}\n0000000000 65535 f \n".encode() + b"".join(f"{o:010d} 00000 n \n".encode() for o in offs)
out += f"trailer\n<< /Size {len(objs)+1} /Root {cat} 0 R >>\nstartxref\n{x}\n%%EOF\n".encode()
open(sys.argv[1], "wb").write(out)
