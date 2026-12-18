from match3 import *
def bucket(b,riv):
    if not b: return None
    if b['u']>=6 and b['ufirst']<2 and len(riv)<=1: return 'A'
    if b['u']>=5 and b['ufirst']<3 and not riv: return 'A2'
    if b['u']>=3 and b['ufirst']<4: return 'B'
    if b['u']>=2 and b['ufirst']<15: return 'C'
    return 'D'
