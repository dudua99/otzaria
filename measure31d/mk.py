# python3 -I make_pdf.py -> /root/sc/book0.pdf (60 pages, outline every 5 pages). Needs reportlab.
import random
from reportlab.lib.pagesizes import A4
from reportlab.pdfgen import canvas

random.seed(1)
c = canvas.Canvas('/root/sc/book0.pdf', pagesize=A4)
w, h = A4
for p in range(1, 61):
    c.bookmarkPage(f'p{p}')
    if p % 5 == 1:
        c.addOutlineEntry(f'Chapter {p//5+1}', f'p{p}', level=0)
    c.setFont('Helvetica-Bold', 18)
    c.drawString(60, h - 60, f'Page {p}')
    c.setFont('Helvetica', 10)
    y = h - 90
    while y > 60:
        c.drawString(60, y, ' '.join(random.choice(['lorem', 'ipsum', 'dolor', 'sit', 'amet', 'consectetur', 'adipiscing', 'elit', 'sed', 'do', 'eiusmod']) for _ in range(14)))
        y -= 13
    c.rect(40, 40, w - 80, h - 80)
    c.showPage()
c.save()
