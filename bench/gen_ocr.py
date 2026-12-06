import random, sys, os
from reportlab.pdfgen import canvas
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
out = sys.argv[1]
pdfmetrics.registerFont(TTFont('FR', '/home/user/otzaria/fonts/FrankRuehlCLM-Medium.ttf'))
pdfmetrics.registerFont(TTFont('NS', '/home/user/otzaria/fonts/NotoSerifHebrew-VariableFont_wdth,wght.ttf'))
rnd = random.Random(67421)
letters = 'אבגדהוזחטיכלמנסעפצקרשתךםןףץ'
def book(name, pages):
    c = canvas.Canvas(os.path.join(out, name + '.pdf'), pagesize=(595, 842))
    for p in range(pages):
        for line in range(45):
            y = 815 - line * 17.5
            x = 575.0
            for ch in range(70):
                t = c.beginText()
                t.setTextRenderMode(3)
                t.setFont('FR' if ch % 2 else 'NS', 11 + (ch % 3))
                t.setTextOrigin(x, y + rnd.uniform(-0.4, 0.4))
                t.textOut(rnd.choice(letters) if ch % 6 else ' ')
                c.drawText(t)
                x -= 7.8
        c.showPage()
    c.save()
total = 0
for i in range(12):
    n = 60 + rnd.randint(0, 140); book('ocr_%02d' % i, n); total += n
book('ocr_large', 600); total += 600
print('books=13 pages=%d' % total)
