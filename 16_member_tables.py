#!/usr/bin/env python3
"""提取官方 exe 里每个类的成员表。
实证布局（x64 静态表，stride 16）：[u64 length][u64 name_ptr]，连续多条。
流程：
 1) 在 .rdata/.data 找 >=3 条的连续 (len,name) 段；
 2) 在 .text 找 lea/mov rip 指向该段起点的指令；
 3) 用同函数内最近的前置“类名串 lea”判定归属类。
输出 out/member_tables.tsv、out/class_members.tsv
"""
import struct,re,bisect,collections
EXE='/home/user/official_exe/FreakEngine.exe'
d=open(EXE,'rb').read()
pe=struct.unpack_from('<I',d,0x3c)[0]; nsec=struct.unpack_from('<H',d,pe+6)[0]
optsz=struct.unpack_from('<H',d,pe+20)[0]; base=struct.unpack_from('<Q',d,pe+24+24)[0]
secs=[];o=pe+24+optsz
for i in range(nsec):
    nm=d[o:o+8].rstrip(b'\0').decode('latin1'); vs,va,rs,ra=struct.unpack_from('<IIII',d,o+8)
    secs.append((nm,base+va,vs,ra,rs)); o+=40
def sec(n): return next(s for s in secs if s[0]==n)
def va_of(off):
    for n,b,vs,ra,rs in secs:
        if ra<=off<ra+rs: return b+(off-ra)
def off_of(va):
    for n,b,vs,ra,rs in secs:
        if b<=va<b+max(vs,rs) and ra: return ra+(va-b)
ident=re.compile(r'^[A-Za-z_$][A-Za-z0-9_$]{0,63}$')
def name_at(va):
    o=off_of(va)
    if o is None: return None
    j=o
    while j<len(d) and 0x20<=d[j]<0x7f and j-o<64: j+=1
    if j>=len(d) or d[j]!=0: return None
    s=d[o:j].decode('latin1')
    return s if ident.match(s) else None
# 1) 找表
tables=[]
for nm in ('.rdata','.data'):
    s=sec(nm); lo,hi=s[3],s[3]+s[4]
    off=lo
    while off<hi-16:
        L=struct.unpack_from('<Q',d,off)[0]; P=struct.unpack_from('<Q',d,off+8)[0]
        if 1<=L<=64 and P>base:
            sname=name_at(P)
            if sname and abs(len(sname)-L)<=1:
                start=off; cnt=0
                while off<hi-16:
                    L2=struct.unpack_from('<Q',d,off)[0]; P2=struct.unpack_from('<Q',d,off+8)[0]
                    if not(1<=L2<=64): break
                    s2=name_at(P2)
                    if not s2 or abs(len(s2)-L2)>1: break
                    cnt+=1; off+=16
                if cnt>=3: tables.append((va_of(start),cnt))
                continue
        off+=16
print('成员表段 %d 个，条目合计 %d'%(len(tables),sum(t[1] for t in tables)))
# 2) 代码引用
tx=sec('.text'); tb=d[tx[3]:tx[3]+tx[4]]; tva=tx[1]
pat=re.compile(rb'(?:[\x40-\x4f])?[\x8d\x8b][\x05\x0d\x15\x1d\x25\x2d\x35\x3d]')
refs=collections.defaultdict(list)
for m in pat.finditer(tb):
    i=m.start(); b0=tb[i]; rex=0x40<=b0<=0x4f
    opl=i+1 if rex else i; ilen=7 if rex else 6
    if i+ilen>len(tb): continue
    disp=struct.unpack_from('<i',tb,opl+2)[0]
    tgt=tva+(i+ilen)+disp
    refs[tgt].append(tva+i)
# 类名 lea（来自 class_table）
cls=[]
for l in open('out/class_table.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    if len(p)>=3: cls.append((int(p[2],16),p[1]))
cls.sort(); ckeys=[c[0] for c in cls]
rows=[];per=collections.Counter();unassigned=0
for start,cnt in tables:
    users=refs.get(start,[])
    owner='?'
    for u in users:
        i=bisect.bisect_right(ckeys,u)-1
        if i>=0 and u-ckeys[i]<0x4000: owner=cls[i][1]; break
    if owner=='?': unassigned+=1
    s=sec('.rdata') if sec('.rdata')[3]<=off_of(start)<sec('.rdata')[3]+sec('.rdata')[4] else sec('.data')
    off=off_of(start)
    for k in range(cnt):
        L=struct.unpack_from('<Q',d,off+16*k)[0]; P=struct.unpack_from('<Q',d,off+16*k+8)[0]
        nm2=name_at(P)
        rows.append((owner,k,nm2,L,hex(start)))
    per[owner]+=cnt
with open('out/member_tables.tsv','w',encoding='utf-8') as f:
    f.write('class\tidx\tmember\tlen\ttable_va\n')
    for r in rows: f.write('\t'.join(map(str,r))+'\n')
with open('out/class_members.tsv','w',encoding='utf-8') as f:
    f.write('class\tcount\tmembers\n')
    agg=collections.defaultdict(list)
    for r in rows: agg[r[0]].append(r[2])
    for c,v in sorted(agg.items(),key=lambda x:-len(x[1])): f.write('%s\t%d\t%s\n'%(c,len(v),','.join(v)))
print('已归属类 %d，未归属表 %d，成员条目 %d'%(len(per)- (1 if '?' in per else 0),unassigned,len(rows)))
print('成员最多:',per.most_common(8))
