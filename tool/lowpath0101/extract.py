# זמני (lowpath0101): מעתיק את השגרות האמיתיות מ-otzaria.iss לקובץ include.
import re, sys
src, out, names = sys.argv[1], sys.argv[2], sys.argv[3:]
text = open(src, encoding='utf-8').read()
parts = []
for name in names:
    m = re.search(r'^(function|procedure) ' + name + r'\b.*?^end;\n', text, re.S | re.M)
    if m:
        parts.append(m.group(0))
open(out, 'w', encoding='utf-8').write('\n'.join(parts))
print(out, [n for n in names if re.search(r'^(function|procedure) ' + n + r'\b', text, re.M)])
