#!/usr/bin/env python3
"""Builds icon_names.json: "<fontFamily>:<hex>" and "<hex>" -> short shape name (what the user SEES).

Scans the icon packages the app uses (pub cache + Flutter SDK material icons).
Usage: python3 icon_names.py <flutter_sdk_dir> <out.json>
"""
import json, os, re, sys, glob

sdk, out = sys.argv[1], sys.argv[2]
roots = [os.path.join(sdk, 'packages/flutter/lib/src/material/icons.dart'),
         os.path.join(sdk, 'packages/flutter/lib/src/cupertino/icons.dart')]
pub = os.path.expanduser('~/.pub-cache')
for pat in ('hosted/*/fluentui_system_icons-*/lib/**/*.dart',
            'git/*otzaria_icons*/lib/**/*.dart',
            'hosted/*/otzaria_icons-*/lib/**/*.dart',
            'git/*/lib/**/*icons*.dart'):
    roots += glob.glob(os.path.join(pub, pat), recursive=True)
# icon packages vendored inside the repo (path dependencies)
roots += glob.glob('packages/**/lib/**/*icons*.dart', recursive=True)

decl = re.compile(r'(?:static\s+const\s+(?:IconData\s+)?)?(\w+)\s*=\s*(?:const\s+)?(\w*IconData)\(\s*0x([0-9a-fA-F]+)([^)]*)\)')
fam_re = re.compile(r"fontFamily:\s*['\"]([^'\"]+)['\"]")
names = {}
for f in roots:
    try:
        src = open(f, encoding='utf-8', errors='ignore').read()
    except OSError:
        continue
    default_fam = None
    m = re.search(r"fontFamily\s*=\s*['\"]([^'\"]+)['\"]|_kFontFam\s*=\s*['\"]([^'\"]+)['\"]", src)
    if m:
        default_fam = m.group(1) or m.group(2)
    for name, cls, hx, rest in decl.findall(src):
        fm = fam_re.search(rest)
        fam = fm.group(1) if fm else (default_fam or ('MaterialIcons' if 'material' in f else ''))
        short = re.sub(r'_(\d+)_(regular|filled|light|outlined|rounded|sharp)$', '', name)
        short = re.sub(r'_(outlined|rounded|sharp|filled|regular)$', '', short)
        key = f'{fam}:{hx.lower()}'
        names.setdefault(key, short)
        names.setdefault(hx.lower(), short)
dec = re.compile(r"(\w+)\s*=\s*IconData\(\s*(\d+)\s*,\s*fontFamily:\s*'([^']+)'")
for f in roots:
    try:
        src = open(f, encoding='utf-8', errors='ignore').read()
    except OSError:
        continue
    for name, num, fam in dec.findall(src):
        short = re.sub(r'_(\d+)_(regular|filled|light|outlined|rounded|sharp)$', '', name)
        names.setdefault(f'{fam}:{int(num):x}', short)
json.dump(names, open(out, 'w', encoding='utf-8'), ensure_ascii=False)
print(f'{len(names)} icon names from {len(roots)} files -> {out}')
