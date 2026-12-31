import re,sys
p='lib/main.dart'; s=open(p).read()
s=s.replace("import 'package:sentry_flutter/sentry_flutter.dart';","import 'package:sentry_flutter/sentry_flutter.dart';\nimport 'package:otzaria/startup_probe.dart';",1)
s=s.replace("  StartupTimeline.instance.finishAtReveal();\n","  StartupTimeline.instance.finishAtReveal();\n  probeMark('REVEAL');\n  probeTimeline(StartupTimeline.instance.toJson());\n",1)
n=0
def rep(m):
    global n; n+=1
    return "unawaited(probeLoad('%s', () => %s(%s)))"%(m.group(1),m.group(1),m.group(2))
s=re.sub(r"unawaited\((_runDeferred\w+|_logJobObjectContainmentFailure|_initializeSentry)\(([^()]*)\)\)",rep,s)
# warmups
for name in ['DictionaryLookupRepository.instance.ensureLoaded','BooksCache.instance.warmUp','AcronymsCache.instance.warmUp','GenerationCache.instance.warmUp','AppFonts.warmUpSystemFontsCache','ReferenceBooksCache.instance.warmUp']:
    old="    %s().catchError("%name
    assert old in s, name
    s=s.replace(old,"    probeLoad('warm.%s', %s).catchError("%(name.split('.')[0],name),1); n+=1
s=s.replace("      await DataRepository.instance.localHebrewBooks;","      await probeLoad('warm.localHebrewBooks', () => DataRepository.instance.localHebrewBooks);",1)
s=s.replace("() => CacheDatabaseHolder.instance.compactIfFragmented()","() => probeLoad('warm.compactCacheDb', CacheDatabaseHolder.instance.compactIfFragmented)",1)
open(p,'w').write(s); print('wrapped',n)
p='lib/navigation/view/main_window_screen.dart'; s=open(p).read()
s=s.replace("if (!_skipsEagerLibraryLoad) libraryBloc.add(LoadLibrary());","probeMark('LOAD_LIBRARY'); if (!_skipsEagerLibraryLoad) libraryBloc.add(LoadLibrary());")
s=s.replace("      StartupTimeline.instance.mark('reveal:firstFrame');","      StartupTimeline.instance.mark('reveal:firstFrame');\n      probeMark('FIRST_FRAME');",1)
s="import 'package:otzaria/startup_probe.dart';\n"+s
open(p,'w').write(s)
