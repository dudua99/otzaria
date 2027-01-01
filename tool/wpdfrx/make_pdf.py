# זמני (winpdfrx0101, לא ל-PR): PDF של 120 עמודים עם טקסט אמיתי ותוכן עניינים.
# שורה 1 בכל עמוד: "Page N alpha bravo charlie delta echo" ב-x=72pt, y=72pt מלמעלה.
import sys
from reportlab.lib.pagesizes import A4
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen import canvas

out = sys.argv[1]
pdfmetrics.registerFont(TTFont('Arial', r'C:\Windows\Fonts\arial.ttf'))
w, h = A4
c = canvas.Canvas(out, pagesize=A4)
c.setTitle('winpdfrx0101 test book')
for n in range(1, 121):
    key = f'p{n}'
    c.bookmarkPage(key)
    if n % 10 == 1:
        c.addOutlineEntry(f'Chapter {n // 10 + 1}', key, level=0)
    c.setFont('Arial', 16)
    c.drawString(72, h - 72 - 16, f'Page {n} alpha bravo charlie delta echo')
    c.setFont('Arial', 14)
    c.drawRightString(w - 72, h - 110 - 14, f'עמוד {n} בדיקת טקסט עברי')
    c.setFont('Arial', 11)
    y = h - 150
    for i in range(38):
        c.drawString(72, y, f'line {i + 1} of page {n}: lorem ipsum dolor sit amet consectetur adipiscing elit')
        y -= 16
    c.drawCentredString(w / 2, 36, str(n))
    c.showPage()
c.save()
print('ok', out)
