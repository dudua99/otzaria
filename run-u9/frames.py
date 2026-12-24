import sys,re,statistics as st
for f in sys.argv[1:]:
    warm=[];f1=[];f2=[];sums=[]
    lines=[l for l in open(f) if 'frame builds us' in l]
    # per run: first line = cold
    for i,l in enumerate(lines):
        nums=[int(x) for x in re.search(r'us ([\d,]+) sum',l).group(1).split(',')]
        if len(nums)>6: continue  # cold (first open: lazy init frames)
        f1.append(nums[0]/1000); f2.append(nums[1]/1000); sums.append(sum(nums)/1000)
    print(f, 'warm n=%d frame1 med %.1f ms, frame2 med %.2f ms (min %.2f max %.2f), sum med %.1f ms'%(len(f1),st.median(f1),st.median(f2),min(f2),max(f2),st.median(sums)))
