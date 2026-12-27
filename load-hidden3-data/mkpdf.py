import sys
out, n = sys.argv[1], int(sys.argv[2])
objs = []
def add(s): objs.append(s); return len(objs)
font = add("<< /Type /Font /Subtype /Type1 /BaseFont /Times-Roman >>")
pages_id = len(objs) + 1 + 2 * n
kids = []
for i in range(n):
    lines = "".join(f"BT /F1 11 Tf 50 {780 - j*14} Td (Page {i+1} line {j+1} lorem ipsum dolor sit amet consectetur adipiscing elit sed do eiusmod) Tj ET\n" for j in range(52))
    c = add(f"<< /Length {len(lines)} >>\nstream\n{lines}endstream")
    kids.append(add(f"<< /Type /Page /Parent {pages_id} 0 R /MediaBox [0 0 612 792] /Contents {c} 0 R /Resources << /Font << /F1 {font} 0 R >> >> >>"))
assert add(f"<< /Type /Pages /Kids [{' '.join(f'{k} 0 R' for k in kids)}] /Count {n} >>") == pages_id
cat = add(f"<< /Type /Catalog /Pages {pages_id} 0 R >>")
b = bytearray(b"%PDF-1.4\n"); offs = []
for i, o in enumerate(objs, 1):
    offs.append(len(b)); b += f"{i} 0 obj\n{o}\nendobj\n".encode()
x = len(b)
b += f"xref\n0 {len(objs)+1}\n0000000000 65535 f \n".encode() + b"".join(f"{o:010d} 00000 n \n".encode() for o in offs)
b += f"trailer\n<< /Size {len(objs)+1} /Root {cat} 0 R >>\nstartxref\n{x}\n%%EOF\n".encode()
open(out, "wb").write(b)
