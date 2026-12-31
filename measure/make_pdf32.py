# python3 -I make_pdf32.py N out.pdf : N pages, A4, each page = a scan-like grey JPEG
# (10 different images, cycling) + a text layer of lorem words, outline every 10 pages.
import random, sys, io
from reportlab.lib.pagesizes import A4
from reportlab.pdfgen import canvas
from reportlab.lib.utils import ImageReader
from PIL import Image, ImageDraw
n = int(sys.argv[1]); out = sys.argv[2]
random.seed(1)
imgs = []
for k in range(10):
    im = Image.new('L', (1240, 1754), 235)
    d = ImageDraw.Draw(im)
    for y in range(120, 1650, 34):
        x = 100
        while x < 1140:
            w = random.randint(30, 110)
            d.rectangle([x, y, x + w, y + 16], fill=random.randint(20, 80))
            x += w + random.randint(12, 24)
    b = io.BytesIO(); im.save(b, 'JPEG', quality=70); b.seek(0)
    imgs.append(ImageReader(b))
c = canvas.Canvas(out, pagesize=A4)
w, h = A4
words = ['lorem', 'ipsum', 'dolor', 'sit', 'amet', 'consectetur', 'adipiscing', 'elit', 'sed', 'do', 'eiusmod']
for p in range(1, n + 1):
    c.bookmarkPage(f'p{p}')
    if p % 10 == 1:
        c.addOutlineEntry(f'Chapter {p//10+1}', f'p{p}', level=0)
    c.drawImage(imgs[p % 10], 0, 0, w, h)
    c.setFont('Helvetica', 10)
    y = h - 90
    while y > 60:
        c.drawString(60, y, ' '.join(random.choice(words) for _ in range(14)))
        y -= 13
    c.showPage()
c.save()
