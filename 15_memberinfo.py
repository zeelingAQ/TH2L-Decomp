#!/usr/bin/env python3
"""直接找 .rdata 里的 hx::MemberInfo 静态数组（成员表），不猜代码。
MemberInfo 布局（x64, hxcpp）: name(ptr) | length(int32)+pad | getter(ptr) | setter(ptr) | unset(ptr)
先扫候选 stride(32/40) 与命中率，再看段。
输出 out/memberinfo_scan.txt, out/member_tables.tsv
"""
import struct,re,collections
EXE='/home/user/official_exe/FreakEngine.exe'
d=open(EXE,'rb').read()
pe=struct.unpack_from('<I',d,0x3c)[0]; nsec=struct.unpack_from('<H',d,pe+6)[0]
optsz=struct.unpack_from('<H',d,pe+20)[0]; base=struct.unpack_from('<Q',d,pe+24+24)[0]
secs=[];o=pe+24+optsz
for i in range(nsec):
    nm=d[o:o+8].rstrip(b'\0').decode('latin1'); vs,va,rs,ra=struct.unpack_from('<IIII',d,o+8)
    secs.append((nm,base+va,vs,ra,rs)); o+=40
def sec(n): return next(s for s in secs if s[0]==n)
tex,bdata=sec('.text'),None
rd=sec('.rdata')
R0,R1=rd[3],rd[3]+rd[4]
T0,T1=tex[3],tex[3]+tex[4]
def q(off):
    return struct.unpack_from('<Q',d,off)[0]
def d32(off): return struct.unpack_from('<i',d,off)[0]
def is_str(va):
    off=None
    for n,b,vs,ra,rs in secs:
        if b<=va<b+max(vs,rs) and ra: off=ra+(va-b); break
    if off is None or off<0 or off>=len(d): return False
    L=d32(off-4) if off>=4 else 0
    # 名字串：可打印且以 \0 结尾
    j=off; n=0
    while j<len(d) and 0x20<=d[j]<0x7f and n<64: j+=1; n+=1
    return n>=2 and j<len(d) and d[j]==0, n
def is_code(va):
    return any(b<=va<b+max(vs,rs) and ra<= (ra+(va-b)) <ra+rs for n,b,vs,ra,rs in secs if n=='.text')
for stride in (32,40,48):
    hits=0; total=0
    for off in range(R0,R1-stride,8):
        name=q(off); L=d32(off+8)
        r=is_str(name)
        if r and r[1] in (L,L-1): hits+=1
        total+=1
    print('stride %d: 名字+长度自洽 %d / %d'%(stride,hits,total))
