# זמני (win8734): אורז את docs/plugin-sdk/examples/design-gallery כ-.otzplugin.
# רק בעותק הארוז: minAppVersion 0.9.98 (גרסת dev) ו-ui.setFullscreen -> ui.showMessage,
# כמו ב-prbody/shots7883-fix.
import os, sys, zipfile
src, out = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    for root, _, files in os.walk(src):
        for f in files:
            full = os.path.join(root, f)
            rel = os.path.relpath(full, src).replace(os.sep, '/')
            data = open(full, 'rb').read()
            if rel == 'manifest.json':
                data = data.replace(b'"minAppVersion": "0.9.99"', b'"minAppVersion": "0.9.98"')
            if rel.endswith('.js'):
                data = data.replace(b"'ui.setFullscreen'", b"'ui.showMessage'")
            z.writestr(rel, data)
print('packed', out)
