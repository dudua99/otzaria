import sys,subprocess,collections,re
B,H=sys.argv[1],sys.argv[2]
pairs=[("lib/core/info/view/app_info_dialog.dart","lib/core/info/view/info_section_view.dart"),
("lib/utils/file/legacy_word_to_otzaria.dart","lib/utils/file/legacy_word_paragraphs.dart"),
("lib/data/data_providers/sqlite_data_provider.dart","lib/data/data_providers/book_toc_reader.dart")]
ren=[(r'\b_InfoSection\b','InfoSectionView'),(r'\b_Text\b','LegacyWordText'),(r'\b_buildParagraphs\b','buildLegacyWordParagraphs'),(r'\b_plainText\b','legacyWordPlainText')]
def norm(l):
  for a,b in ren: l=re.sub(a,b,l)
  return l.strip()
skip=lambda l: (not l) or l.startswith(('import ','export ','library;')) or l in ('show','hide')
for old,new in pairs:
  d=subprocess.run(['git','diff','-U0',B,H,'--',old],capture_output=True,text=True).stdout.splitlines()
  rem=collections.Counter(norm(x[1:]) for x in d if x.startswith('-') and not x.startswith('---'))
  add_old=collections.Counter(norm(x[1:]) for x in d if x.startswith('+') and not x.startswith('+++'))
  newtxt=subprocess.run(['git','show',f'{H}:{new}'],capture_output=True,text=True).stdout.splitlines()
  addn=collections.Counter(norm(x) for x in newtxt)
  # removed from old should equal new-file content + lines re-added in old (renamed)
  lost=rem-(addn+add_old); extra=addn-rem
  lost={k:v for k,v in lost.items() if not skip(k)}; extra={k:v for k,v in extra.items() if not skip(k)}
  print('==',old,'->',new); print(' LOST',lost); print(' EXTRA',extra)
  print(' old-added (non-import):',{k:v for k,v in add_old.items() if not skip(k)})
