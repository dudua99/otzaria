import sys
from reportlab.pdfgen import canvas
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
out = sys.argv[1]
pdfmetrics.registerFont(TTFont('H', '/usr/share/fonts/truetype/noto/NotoSerifHebrew-Regular.ttf'))
c = canvas.Canvas(out, pagesize=(595, 842))
# structure: 3 tractates (roots), each with 3 chapters, each chapter with 2 sub-sections
roots = ['מסכת ראשונה', 'מסכת שנייה', 'מסכת שלישית']
chap = ['פרק א', 'פרק ב', 'פרק ג']
sub = ['משנה א', 'משנה ב']
page = 0
entries = []
for ri, r in enumerate(roots):
    for ci, ch in enumerate(chap):
        for si, s in enumerate(sub):
            page += 1
            key = f'p{page}'
            c.setFont('H', 28)
            text = f'{r} {ch} {s}'
            c.drawRightString(540, 760, text[::-1])
            c.setFont('H', 16)
            c.drawRightString(540, 700, f'עמוד {page}'[::-1])
            c.bookmarkPage(key)
            if ci == 0 and si == 0:
                c.bookmarkPage(key+'r')
                c.addOutlineEntry(r, key+'r', level=0, closed=False)
            if si == 0:
                c.bookmarkPage(key+'c')
                c.addOutlineEntry(ch, key+'c', level=1, closed=False)
            c.addOutlineEntry(s, key, level=2, closed=False)
            c.showPage()
c.save()
print('pages', page)
