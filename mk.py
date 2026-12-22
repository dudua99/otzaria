import sys
sizes=[(595,842),(420,595),(595,842),(842,595),(420,595),(595,842),(842,595),(595,842),(420,595),(595,842)]
objs=[]
def add(b): objs.append(b); return len(objs)
font=add(b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold >>")
pages_id_placeholder=None
page_ids=[]
content_ids=[]
for i,(w,h) in enumerate(sizes,1):
    s=f"0.85 0.9 1 rg 0 0 {w} {h} re f 0 0 0 RG 6 w 3 3 {w-6} {h-6} re S BT /F1 120 Tf 0 0 0 rg {w/2-70} {h/2} Td ({i}) Tj ET BT /F1 28 Tf {w/2-80} {h/2-60} Td ({w}x{h}) Tj ET".encode()
    content_ids.append(add(b"<< /Length %d >>\nstream\n"%len(s)+s+b"\nendstream"))
pages_index=len(objs)+1+len(sizes)
for i,(w,h) in enumerate(sizes):
    page_ids.append(add(f"<< /Type /Page /Parent {pages_index} 0 R /MediaBox [0 0 {w} {h}] /Resources << /Font << /F1 {font} 0 R >> >> /Contents {content_ids[i]} 0 R >>".encode()))
pages=add(("<< /Type /Pages /Kids [%s] /Count %d >>"%(" ".join(f"{p} 0 R" for p in page_ids),len(page_ids))).encode())
assert pages==pages_index
cat=add(f"<< /Type /Catalog /Pages {pages} 0 R >>".encode())
out=bytearray(b"%PDF-1.4\n")
offs=[]
for n,o in enumerate(objs,1):
    offs.append(len(out)); out+=f"{n} 0 obj\n".encode()+o+b"\nendobj\n"
x=len(out)
out+=f"xref\n0 {len(objs)+1}\n0000000000 65535 f \n".encode()
for o in offs: out+=f"{o:010d} 00000 n \n".encode()
out+=f"trailer\n<< /Size {len(objs)+1} /Root {cat} 0 R >>\nstartxref\n{x}\n%%EOF\n".encode()
open(sys.argv[1],'wb').write(out)
