# שימוש: python3 -I fix_7399.py "<נתיב ל-דרך המלך (ראפפורט).txt>"
# מסיר את ההדגשה מגוף הקטע הראשון בכל ערך של הפירוש הארוך ([א], [ב], ...);
# הסימן והדיבור המתחיל נשארים מודגשים. הטקסט עצמו (בלי תגיות) ומספר השורות לא משתנים.
import re, sys
p = sys.argv[1]
src = open(p, encoding='utf-8').read()
pat = re.compile(r'<b>(\[[^\]]{1,4}\] ?)</b><b>([^<]*)</b><b>( [^<]*)</b>')
new, n = pat.subn(lambda m: '<b>' + m.group(1) + m.group(2) + '</b>' + m.group(3), src)
strip = lambda s: re.sub(r'<[^>]+>', '', s)
assert strip(src) == strip(new) and src.count('\n') == new.count('\n')
open(p, 'w', encoding='utf-8').write(new)
print('fixed', n)
