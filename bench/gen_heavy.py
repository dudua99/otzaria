import random, sys, os, zlib
from reportlab.pdfgen import canvas
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.utils import ImageReader
out = sys.argv[1]
pdfmetrics.registerFont(TTFont('FR', '/home/user/otzaria/fonts/FrankRuehlCLM-Medium.ttf'))
rnd = random.Random(6742)
letters = 'אבגדהוזחטיכלמנסעפצקרשתךםןףץ'
words = [''.join(rnd.choice(letters) for _ in range(rnd.randint(2, 7))) for _ in range(3000)]
try:
    from PIL import Image
except ImportError:
    Image = None
def book(name, pages, scanned):
    c = canvas.Canvas(os.path.join(out, name + '.pdf'), pagesize=(595, 842))
    img = None
    for p in range(pages):
        if scanned and Image is not None:
            im = Image.frombytes('L', (320, 480), bytes(rnd.getrandbits(8) for _ in range(320*480)))
            c.drawImage(ImageReader(im), 18, 20, 560, 800)
        for line in range(35):
            x = 570
            y = 810 - line * 22
            for w in range(9):
                word = rnd.choice(words)
                t = c.beginText()
                if scanned:
                    t.setTextRenderMode(3)
                t.setFont('FR', 13)
                t.setTextOrigin(x - 55, y)
                t.textOut(word)
                c.drawText(t)
                x -= 60
        c.showPage()
    c.save()
total = 0
for i in range(30):
    n = 50 + rnd.randint(0, 250); book('text_%02d' % i, n, False); total += n
for i in range(3):
    book('large_text_%d' % i, 1500, False); total += 1500
for i in range(3):
    book('scanned_%d' % i, 300, True); total += 300
print('books=36 pages=%d' % total)
