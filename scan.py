import re, sys, subprocess, json
HEB = re.compile(r'[\u05d0-\u05ea]')
OK_CALLS = {'settingsText', 'contentText', 'resolveSettingsText', 'buildSettingsTextKey', 'isolateHebrewLines'}
DATA_CALLS = {'debugPrint', 'print', 'log', 'Exception', 'StateError', 'ArgumentError', 'assert', 'RegExp',
              'contains', 'startsWith', 'endsWith', 'replaceAll', 'replaceFirst', 'split', 'indexOf', 'FormatException',
              'UnsupportedError', 'Key', 'ValueKey', 'info', 'warning', 'severe', 'fine', 'debug', 'error', 'logInfo',
              'logError', 'logWarning', 'record', 'lastIndexOf', 'matchAsPrefix', 'trace', 'reportError'}

def scan(path):
    src = open(path, encoding='utf-8').read()
    out = []
    i, n, line = 0, len(src), 1
    stack = []  # call names
    last_ident = ''
    while i < n:
        c = src[i]
        if c == '\n':
            line += 1; i += 1; continue
        if src.startswith('//', i):
            j = src.find('\n', i); i = n if j < 0 else j; continue
        if src.startswith('/*', i):
            j = src.find('*/', i); seg = src[i:j+2]; line += seg.count('\n'); i = j + 2; continue
        m = re.match(r"r?('''|\"\"\"|'|\")", src[i:i+4])
        if m:
            q = m.group(1); start = i + len(m.group(0)); raw = m.group(0).startswith('r')
            j = start; sline = line
            while j < n:
                if not raw and src[j] == '\\': j += 2; continue
                if src.startswith(q, j): break
                if src[j] == '$' and j + 1 < n and src[j+1] == '{':
                    depth = 1; j += 2
                    while j < n and depth:
                        if src[j] == '{': depth += 1
                        elif src[j] == '}': depth -= 1
                        j += 1
                    continue
                j += 1
            s = src[start:j]
            line += src[i:j+len(q)].count('\n')
            if HEB.search(s):
                out.append((sline, s, list(stack)))
            i = j + len(q); last_ident = ''; continue
        if c.isalpha() or c == '_':
            m = re.match(r'[A-Za-z_]\w*', src[i:]); last_ident = m.group(0); i += len(last_ident); continue
        if c in '([{':
            stack.append(last_ident if c == '(' else c); last_ident = ''; i += 1; continue
        if c in ')]}':
            if stack: stack.pop()
            i += 1; last_ident = ''; continue
        if not c.isspace(): last_ident = '' if c not in '.<>?!' else last_ident
        i += 1
    return out

base = sys.argv[1]
for path in open(sys.argv[2]).read().split():
    hits = scan(path)
    if not hits: continue
    blame = subprocess.run(['git', 'blame', '--line-porcelain', '-w', base + '..upstream/dev', '--', path],
                           capture_output=True, text=True).stdout
    owner = {}
    cur = None; ln = None
    for bl in blame.split('\n'):
        m = re.match(r'^([0-9a-f^]{40}) \d+ (\d+)', bl)
        if m: cur = m.group(1); ln = int(m.group(2)); owner[ln] = cur
    for (l, s, stack) in hits:
        if any(x in OK_CALLS for x in stack): continue
        if any(x in DATA_CALLS for x in stack): continue
        c = owner.get(l, '')
        if not c or c.startswith('^'): continue
        print(json.dumps({'file': path, 'line': l, 'commit': c[:10], 'text': s[:120], 'stack': stack[-3:]}, ensure_ascii=False))
