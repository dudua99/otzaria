# Temporary probe for #7881: patches the plain template runner (size logging)
# and the window_manager checkout (per variant).
import pathlib, sys, re
variant, app, wm = sys.argv[1], pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3])

fw = app / 'windows' / 'runner' / 'flutter_window.cpp'
src = fw.read_text()
hook = r'''
#include <commctrl.h>
#include <cstdio>
#pragma comment(lib, "comctl32.lib")
static LRESULT CALLBACK F81Proc(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR id, DWORD_PTR) {
  if (m == WM_SIZE || m == WM_WINDOWPOSCHANGED) {
    char path[512]; size_t n = 0; getenv_s(&n, path, sizeof(path), "F81_OUT");
    if (n) {
      strcat_s(path, "\\sizes.log");
      FILE* f = nullptr; fopen_s(&f, path, "a");
      if (f) {
        RECT c; GetClientRect(h, &c);
        if (m == WM_SIZE)
          fprintf(f, "%lu %s WM_SIZE type=%d %dx%d\n", GetTickCount(), id == 1 ? "top  " : "child",
                  (int)w, (int)LOWORD(l), (int)HIWORD(l));
        fclose(f);
      }
    }
  }
  return DefSubclassProc(h, m, w, l);
}
static void F81Hook(HWND child) {
  SetWindowSubclass(::GetAncestor(child, GA_ROOT), F81Proc, 1, 0);
  SetWindowSubclass(child, F81Proc, 2, 0);
}
'''
anchor = 'SetChildContent(flutter_controller_->view()->GetNativeWindow());'
if anchor in src:
    src = src.replace('#include "flutter_window.h"', '#include "flutter_window.h"\n' + hook, 1)
    src = src.replace(anchor, anchor + '\n  F81Hook(flutter_controller_->view()->GetNativeWindow());', 1)
    fw.write_text(src)
    print('runner hooked')
else:
    print('runner NOT hooked (anchor missing)')

plugin = wm / 'packages' / 'window_manager' / 'windows' / 'window_manager_plugin.cpp'
mgr = wm / 'packages' / 'window_manager' / 'windows' / 'window_manager.cpp'
p = plugin.read_text(); m = mgr.read_text()
if 'noforce' in variant:
    old = '      window_manager->ForceChildRefresh();\n      _EmitEvent("leave-full-screen");'
    assert old in p, 'noforce anchor'
    p = p.replace(old, '      _EmitEvent("leave-full-screen");')
if 'order' in variant:
    old = '''    } else {
      ::SetWindowPos(
          mainWindow, nullptr, g_frame_before_fullscreen.left,'''
    assert old in m, 'order anchor'
    m = m.replace(old, '''    } else {
      title_bar_style_ = g_title_bar_style_before_fullscreen;
      is_frameless_ = false;
      ::SetWindowPos(
          mainWindow, nullptr, g_frame_before_fullscreen.left,''')
plugin.write_text(p); mgr.write_text(m)
print('variant', variant, 'patched')

ps = app / 'pubspec.yaml'
y = ps.read_text()
anchor = 'dependencies:\n  flutter:\n    sdk: flutter\n'
assert anchor in y, 'pubspec anchor'
y = y.replace(anchor, anchor + '  window_manager:\n    path: ' + (wm / 'packages' / 'window_manager').as_posix() + '\n', 1)
ps.write_text(y)
print('pubspec patched')

y = ps.read_text()
a2 = 'dev_dependencies:\n  flutter_test:\n    sdk: flutter\n'
assert a2 in y, 'dev anchor'
y = y.replace(a2, a2 + '  integration_test:\n    sdk: flutter\n', 1)
ps.write_text(y)
print('integration_test added')
