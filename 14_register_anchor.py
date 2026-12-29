#!/usr/bin/env python3
"""按 __register 模式定位类的成员表（纯字节模式，不依赖反汇编器）。
成对特征：`lea rdx,[rip+名字串]` … 紧接着 `mov ecx, strlen(名)` 或 `strlen+1`。
输出 out/member_table.tsv, out/register_runs.tsv, out/class_members.tsv
"""
import re,struct,collections,bisect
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
    return None
# 标识符串
strmap={}
for nm in ('.rdata','.data'):
    s=sec(nm); body=d[s[3]:s[3]+s[4]]
    for m in re.finditer(rb'[A-Za-z_$][A-Za-z0-9_$]{1,63}',body):
        if m.end()<len(body) and body[m.end()]==0: strmap[s[1]+m.start()]=m.group().decode('latin1')
print('标识符串 %d'%len(strmap))
tx=sec('.text'); tb=d[tx[3]:tx[3]+tx[4]]; tva=tx[1]
# lea reg,[rip+disp32] : REX 8d modrm(05/0d/15/1d/25/2d/35/3d)
pat=re.compile(rb'(?:[\x40-\x4f])?[\x8d][\x05\x0d\x15\x1d\x25\x2d\x35\x3d]')
moffs=re.compile(rb'\xb8[\x00-\xff]{4}')     # mov eax/ecx/edx..., imm32
c7    =re.compile(rb'\xc7[\xc0-\xc7][\x00-\xff]{4}')
regs=[]
for m in pat.finditer(tb):
    i=m.start(); b0=tb[i]; rex=0x40<=b0<=0x4f
    opl=i+1 if rex else i
    ilen=7 if rex else 6
    if i+ilen>len(tb): continue
    disp=struct.unpack_from('<i',tb,opl+2)[0]
    end=tva+(i+ilen)
    tgt=end+disp
    nm=strmap.get(tgt)
    if not nm: continue
    L=len(nm)
    ok=False
    for mm in list(moffs.finditer(tb,i+ilen,i+ilen+24))+list(c7.finditer(tb,i+ilen,i+ilen+24)):
        v=struct.unpack_from('<I',tb,mm.end()-4)[0]
        if v in (L,L+1): ok=True; break
    if ok: regs.append((tva+i,nm))
print('成员注册候选 %d'%len(regs))
cls=[]
for l in open('out/class_table.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    if len(p)>=3: cls.append((int(p[2],16),p[1]))
cls.sort(); keys=[c[0] for c in cls]
runs=[];cur=[]
for a,nm in regs:
    if cur and a-cur[-1][0]>260: runs.append(cur); cur=[]
    cur.append((a,nm))
if cur: runs.append(cur)
rows=[];rr=[];per=collections.Counter()
for r in runs:
    if len(r)<3: continue
    i=bisect.bisect_right(keys,r[0][0])-1
    owner=cls[i][1] if i>=0 else '?'
    for k,(a,nm) in enumerate(r): rows.append((owner,k,nm,hex(a)))
    rr.append((owner,len(r),hex(r[0][0]))); per[owner]+=len(r)
with open('out/member_table.tsv','w',encoding='utf-8') as f:
    f.write('class\tidx\tmember\taddr\n'); [f.write('\t'.join(map(str,x))+'\n') for x in rows]
with open('out/register_runs.tsv','w',encoding='utf-8') as f:
    f.write('class\tn\tstart\n'); [f.write('\t'.join(map(str,x))+'\n') for x in rr]
with open('out/class_members.tsv','w',encoding='utf-8') as f:
    f.write('class\tmembers\n')
    for c,m in per.most_common(): f.write('%s\t%s\n'%(c,','.join(x[1] for r in runs for x in r if x[1] in dict((n,nm) for n,nm in r) and False)))
print('段 %d，类 %d，成员 %d'%(len(rr),len(per),len(rows)))
print('成员最多:',per.most_common(10))
