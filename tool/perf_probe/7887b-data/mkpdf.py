import random, sys
from PIL import Image, ImageDraw, ImageFont
random.seed(7)
W,H=2000,3000
font=None
for path in ['/usr/share/fonts/truetype/noto/NotoSerifHebrew-Regular.ttf','/usr/share/fonts/truetype/noto/NotoSansHebrew-Regular.ttf','/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf']:
    try: font=ImageFont.truetype(path,30); break
    except Exception: pass
letters='אבגדהוזחטיכלמנסעפצקרשת'
pages=[]
for n in range(int(sys.argv[2])):
    im=Image.new('L',(W,H),235)
    d=ImageDraw.Draw(im)
    # paper noise blocks
    for _ in range(400):
        x,y=random.randrange(W),random.randrange(H); d.point((x,y),fill=random.randrange(180,255))
    y=150
    while y<H-150:
        x=W-120
        while x>120:
            w=' '.join(''.join(random.choice(letters) for _ in range(random.randint(2,6))) for _ in range(3))
            d.text((x,y),w,font=font,fill=random.randint(10,60),anchor='ra')
            x-=random.randint(260,360)
        y+=random.randint(38,46)
    pages.append(im)
pages[0].save(sys.argv[1],save_all=True,append_images=pages[1:],resolution=200,quality=80)
