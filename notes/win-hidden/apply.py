import re,shutil,os,sys
here=os.path.dirname(os.path.abspath(__file__))
shutil.copy(os.path.join(here,'zz_local_probe.dart'),'lib/zz_local_probe.dart')
def ed(p,f):
    s=open(p,encoding='utf-8',newline='').read(); t=f(s); assert t!=s,p; open(p,'w',encoding='utf-8',newline='').write(t)
if 'zz_local_probe' not in open('lib/main.dart',encoding='utf-8').read():
    ed('lib/main.dart',lambda s:re.sub(r'(void main\(List<String> args\) async \{\r?\n)',r'\1  registerLocalProbe();\n',re.sub(r'^import ',"import 'package:otzaria/zz_local_probe.dart';\nimport ",s,count=1,flags=re.M),count=1))
if 'LOCAL TEST ONLY' not in open('lib/tour/bloc/tour_cubit.dart',encoding='utf-8').read():
    ed('lib/tour/bloc/tour_cubit.dart',lambda s:s.replace('bool startIfNeeded({required bool libraryLoaded}) {','bool startIfNeeded({required bool libraryLoaded}) {\n    return false; // LOCAL TEST ONLY',1))
CPP='''
// LOCAL TEST ONLY: who asks for accessibility objects?
static LRESULT CALLBACK ProbeGetObject(HWND h, UINT m, WPARAM w, LPARAM l, UINT_PTR, DWORD_PTR) {
  if (m == WM_GETOBJECT) {
    char path[512] = {0};
    if (::GetEnvironmentVariableA("OTZ_GETOBJ_LOG", path, 512)) {
      FILE* f = nullptr; fopen_s(&f, path, "a");
      if (f) {
        void* fr[40]; USHORT c = ::CaptureStackBackTrace(0, 40, fr, nullptr);
        fprintf(f, "%llu obj=%08lX wparam=%llX insend=%lX :", ::GetTickCount64(), (DWORD)(DWORD_PTR)l, (unsigned long long)w, ::InSendMessageEx(nullptr));
        char last[MAX_PATH] = {0};
        for (USHORT i = 0; i < c; i++) { HMODULE mod = nullptr; char n[MAX_PATH] = {0};
          ::GetModuleHandleExA(6, (LPCSTR)fr[i], &mod); if (mod) ::GetModuleFileNameA(mod, n, MAX_PATH);
          const char* b = strrchr(n, 92); b = b ? b + 1 : n; if (strcmp(b, last)) { fprintf(f, " %s", b); strcpy_s(last, b); } }
        fprintf(f, "\\n"); fclose(f);
      }
    }
    DWORD o = (DWORD)(DWORD_PTR)l;
    if (::GetEnvironmentVariableA("OTZ_BLOCK_A11Y", path, 512) && (o == 0xFFFFFFFC || o == 0xFFFFFFE7)) return 0;
  }
  return ::DefSubclassProc(h, m, w, l);
}
'''
if 'ProbeGetObject' not in open('windows/runner/flutter_window.cpp',encoding='utf-8').read():
    def f(s):
        i=s.index('#include "window_centering.h"')+len('#include "window_centering.h"'); s=s[:i]+'\n'+CPP+s[i:]
        k='  SetChildContent(flutter_controller_->view()->GetNativeWindow());'
        return s.replace(k,'  ::SetWindowSubclass(flutter_controller_->view()->GetNativeWindow(), ProbeGetObject, 0x7A7A, 0);\n'+k,1)
    ed('windows/runner/flutter_window.cpp',f)
