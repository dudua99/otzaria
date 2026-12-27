import json,sys,collections
st=json.load(open(sys.argv[1]))
print('samples',len(st))
# for each sample, the deepest(=closest to top) frame from otzaria package or super_sliver_list, and topmost app frame
c=collections.Counter(); c2=collections.Counter()
for s in st:
    app=[f for f in s if 'otzaria' in f or 'text_book/' in f or 'page_shape' in f]
    # stack top-first: first app frame = innermost app frame
    c[app[0] if app else '(none)']+=1
    for f in set(app): c2[f]+=1
for k,v in c.most_common(25): print(v,'INNER',k)
print('---')
for k,v in c2.most_common(40): print(v,'INCL',k)
