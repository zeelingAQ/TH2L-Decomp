#!/usr/bin/env python3
"""给未归属的成员表定类：用成员名反查 get_/set_<成员> 方法属于哪个类，投票归属。"""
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
    s=d[o:j].decode('latin1'); return s if ident.match(s) else None
tables=[]
for nm in ('.rdata','.data'):
    s=sec(nm); lo,hi=s[3],s[3]+s[4]; off=lo
    while off<hi-16:
        L=struct.unpack_from('<Q',d,off)[0]; P=struct.unpack_from('<Q',d,off+8)[0]
        if 1<=L<=64 and P>base:
            s1=name_at(P)
            if s1 and abs(len(s1)-L)<=1:
                start=off; cnt=0; mem=[]
                while off<hi-16:
                    L2=struct.unpack_from('<Q',d,off)[0]; P2=struct.unpack_from('<Q',d,off+8)[0]
                    if not(1<=L2<=64): break
                    s2=name_at(P2)
                    if not s2 or abs(len(s2)-L2)>1: break
                    mem.append(s2); cnt+=1; off+=16
                if cnt>=3: tables.append((va_of(start),mem))
                continue
        off+=16
# 方法索引：类 -> 方法集合；成员 -> 候选类
cls_m={}
for l in open('out/classes_merged.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    if len(p)>=4: cls_m[p[0]+'.'+p[1]]=set(x for x in p[3].split(',') if x)
acc=collections.defaultdict(set)
for c,ms in cls_m.items():
    for m in ms:
        for pre in ('get_','set_','is_'):
            if m.startswith(pre): acc[m[len(pre):]].add(c)
        acc[m].add(c)
def vote(mem):
    sc=collections.Counter()
    for m in mem:
        for c in acc.get(m,()): sc[c]+=1
    return sc
rows=[];assigned=0;unass=0;cov=collections.Counter()
for start,mem in tables:
    sc=vote(mem)
    if not sc: unass+=1; continue
    c,top=sc.most_common(1)[0]
    if top<2: unass+=1; continue
    assigned+=1
    for k,m in enumerate(mem): rows.append((c,k,m,hex(start)))
    cov[c]+=len(mem)
with open('out/member_tables.tsv','w',encoding='utf-8') as f:
    f.write('class\tidx\tmember\ttable_va\n')
    for r in rows: f.write('\t'.join(map(str,r))+'\n')
agg=collections.defaultdict(list)
for r in rows: agg[r[0]].append(r[2])
with open('out/class_members.tsv','w',encoding='utf-8') as f:
    f.write('class\tcount\tmembers\n')
    for c,v in sorted(agg.items(),key=lambda x:-len(x[1])): f.write('%s\t%d\t%s\n'%(c,len(v),','.join(v)))
print('表 %d 个；投票归属成功 %d，放弃 %d'%(len(tables),assigned,unass))
print('覆盖类 %d 个，成员条目 %d'%(len(agg),len(rows)))
for c,v in sorted(agg.items(),key=lambda x:-len(x[1]))[:10]: print('  %-40s %d'%(c,len(v)))
