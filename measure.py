import sys
from PIL import Image
# usage: measure.py png y_logical rowRight_logical boxLeft_logical dpr   (RTL: dots to the right of the row)
f, yl, rr, bl, s = sys.argv[1], float(sys.argv[2]), float(sys.argv[3]), float(sys.argv[4]), float(sys.argv[5])
im = Image.open(f).convert('RGB')
y = int(yl*s)
px = lambda x: im.getpixel((x, y))
lum = lambda c: 0.2126*c[0] + 0.7152*c[1] + 0.0722*c[2]
rowEnd = round(rr*s) - 1          # last px of row background
seg = [px(i) for i in range(rowEnd+1, rowEnd+1+int(3*s))]
P = max(set(seg), key=seg.count)
d = lambda x: abs(lum(px(x)) - lum(P))
z0, z1 = int((bl+3)*s), int((bl+13)*s)
ink = [x for x in range(z0, z1) if d(x) > 3]
a, b = ink[0], ink[-1]
full = max(d(x) for x in ink)
cov = lambda x: min(1.0, d(x)/full)
x = rowEnd + 1
while d(x) <= 3 and x < a: x += 1
innerStart = x
inner = (a - (rowEnd+1)) + (1 - cov(a))
x = b + 1
while d(x) <= 3: x += 1
outer = (x - b - 1) + (1 - cov(b))
print(f"{f.split('/')[-1]}: dpr={s} rowbg_end={rowEnd} ink_px=[{a},{b}] obstacle_px={x} {px(x)} | outer_clean={outer/s:.2f} dots={(b-a+1)/s:.2f} inner_clean={inner/s:.2f} (logical; physical {outer:.1f}/{b-a+1}/{inner:.1f})")
