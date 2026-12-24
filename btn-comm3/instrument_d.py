# LOCAL instrumentation for btn-comm3 D (never committed): logs every setState in
# page_shape_screen.dart / simple_text_viewer.dart with file:line, every
# SimpleTextViewer/PageShapeScreen build, and every BlocBuilder<TextBookBloc>
# rebuild in simple_text_viewer with the changed TextBookLoaded fields.
import re, sys, pathlib
root = pathlib.Path(sys.argv[1])
helper = '''
// LOCAL probe helper (btn-comm3 D), never committed.
void probeLog(String tag) {
  try {
    File('/tmp/w/dpass.log').writeAsStringSync(
      '${DateTime.now().microsecondsSinceEpoch}\\t$tag\\n',
      mode: FileMode.append,
    );
  } catch (_) {}
}

void probeSetState(Object s, String tag, VoidCallback fn) {
  probeLog('setState $tag');
  (s as dynamic).setState(fn);
}
'''
for rel, short in [('lib/text_book/view/page_shape/page_shape_screen.dart', 'pss'),
                   ('lib/text_book/view/page_shape/simple_text_viewer.dart', 'stv')]:
    p = root / rel
    lines = p.read_text(encoding='utf-8').split('\n')
    out = []
    for i, line in enumerate(lines, 1):
        # only bare setState( calls (not definitions, not other names)
        line = re.sub(r'(?<![\w.])setState\(', f"probeSetState(this, '{short}:{i}', ", line)
        out.append(line)
    s = '\n'.join(out)
    if "import 'dart:io';" not in s:
        s = "import 'dart:io';\n" + s
    if short == 'pss':
        s += helper
    else:
        s = s.replace("import 'dart:io';\n", "import 'dart:io';\nimport 'package:otzaria/text_book/view/page_shape/page_shape_screen.dart' show probeLog, probeSetState;\n", 1)
    p.write_text(s, encoding='utf-8')
print('ok')
# builds
for rel, short in [('lib/text_book/view/page_shape/page_shape_screen.dart', 'pss'),
                   ('lib/text_book/view/page_shape/simple_text_viewer.dart', 'stv')]:
    p = root / rel
    lines = p.read_text(encoding='utf-8').split('\n')
    out = []
    for i, line in enumerate(lines, 1):
        out.append(line)
        if line.strip() == 'Widget build(BuildContext context) {':
            out.append(f"    probeLog('build {short}:{i} $runtimeType');")
        if short == 'stv' and line.strip() == 'builder: (context, state) {' and 'buildWhen: widget.isMainText' in '\n'.join(lines[i-6:i]):
            out.append(f"              probeLog('blocbuild {short}:{i} main=${{widget.isMainText}}');")
    p.write_text('\n'.join(out), encoding='utf-8')
print('ok2')
