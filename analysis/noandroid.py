import re,sys,os
root=sys.argv[1]
for f in ['build.gradle.kts','core/build.gradle.kts','dao/build.gradle.kts']:
    p=os.path.join(root,f); s=open(p).read()
    s=re.sub(r'\n\s*alias\(libs\.plugins\.android\.(library|application)\)(\.apply\(false\))?','',s)
    s=re.sub(r'\n    android \{\n(?:.*\n)*?    \}\n','\n',s)
    s=re.sub(r'\n        androidMain\.dependencies \{\n(?:.*\n)*?        \}\n','\n',s)
    open(p,'w').write(s)
p=os.path.join(root,'core/build.gradle.kts'); s=open(p).read()
s=s.replace('            compileOnly(libs.compose.runtime)\n',''); open(p,'w').write(s)
d=os.path.join(root,'core/src/commonMain/kotlin/androidx/compose/runtime'); os.makedirs(d,exist_ok=True)
open(os.path.join(d,'Stable.kt'),'w').write('package androidx.compose.runtime\n\n@Target(AnnotationTarget.CLASS, AnnotationTarget.FUNCTION, AnnotationTarget.PROPERTY)\nannotation class Stable\n')
