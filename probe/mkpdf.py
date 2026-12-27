import sys
def make(path, pages):
    objs = []
    def add(b): objs.append(b); return len(objs)
    font = add(b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>")
    page_ids = []
    pages_id_placeholder = len(objs) + 1 + 2*pages  # computed later
    contents = []
    for i in range(pages):
        lines = [f"BT /F1 11 Tf 50 {780 - 14*j} Td (Page {i+1} line {j+1} lorem ipsum dolor sit amet consectetur) Tj ET" for j in range(50)]
        s = "\n".join(lines).encode()
        contents.append(add(b"<< /Length %d >>\nstream\n" % len(s) + s + b"\nendstream"))
    pages_id = len(objs) + pages + 1
    for c in contents:
        page_ids.append(add(b"<< /Type /Page /Parent %d 0 R /MediaBox [0 0 595 842] /Contents %d 0 R /Resources << /Font << /F1 %d 0 R >> >> >>" % (pages_id, c, font)))
    assert add(b"<< /Type /Pages /Kids [%s] /Count %d >>" % (b" ".join(b"%d 0 R" % p for p in page_ids), pages)) == pages_id
    cat = add(b"<< /Type /Catalog /Pages %d 0 R >>" % pages_id)
    out = bytearray(b"%PDF-1.4\n"); offs = []
    for n, o in enumerate(objs, 1):
        offs.append(len(out)); out += b"%d 0 obj\n" % n + o + b"\nendobj\n"
    x = len(out)
    out += b"xref\n0 %d\n0000000000 65535 f \n" % (len(objs)+1) + b"".join(b"%010d 00000 n \n" % o for o in offs)
    out += b"trailer\n<< /Size %d /Root %d 0 R >>\nstartxref\n%d\n%%%%EOF\n" % (len(objs)+1, cat, x)
    open(path, "wb").write(out)
make(sys.argv[1], 40); make(sys.argv[2], 60)
