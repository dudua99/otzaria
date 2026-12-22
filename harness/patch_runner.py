import sys,re
p=sys.argv[1]+'/linux/runner/my_application.cc'
import os
if not os.path.exists(p): p=sys.argv[1]+'/linux/my_application.cc'
s=open(p).read()
if 'OTZ_IMPELLER' not in s:
    s=s.replace('g_autoptr(FlDartProject) project = fl_dart_project_new();','g_autoptr(FlDartProject) project = fl_dart_project_new();\n  { const char* otz_e = g_getenv("OTZ_IMPELLER"); if (otz_e) fl_dart_project_set_enable_impeller(project, otz_e[0] == \'1\'); }',1)
    assert 'OTZ_IMPELLER' in s
    open(p,'w').write(s)
print('patched',p)
