#!/usr/bin/env python3
"""扫 .text 里所有「lea reg,[rip+disp] → 指向 Haxe 全限定类名串」的指令，
按出现顺序收集，重建官方的**类注册表顺序**（hxcpp __boot 里的类表）。
输出 out/class_table.tsv: 序号<TAB>类名<TAB>指令地址
"""
import re,struct,os,sys
EXE=os.environ.get('EXE','/home/user/official_exe/FreakEngine.exe')
d=open(EXE,'rb').read()
pe=struct.unpack_from('<I',d,0x3c)[0]; n=struct.unpack_from('<H',d,pe+6)[0]
optsz=struct.unpack_from('<H',d,pe+20)[0]; base=struct.unpack_from('<Q',d,pe+24+24)[0]
secs=[];o=pe+24+optsz
for i in range(n):
    nm=d[o:o+8].rstrip(b'\0').decode('latin1'); vs,va,rs,ra=struct.unpack_from('<IIII',d,o+8)
    secs.append((nm,base+va,vs,ra,rs)); o+=40
def S(x): return [s for s in secs if s[0]==x][0]
tx=S('.text'); tb=d[tx[3]:tx[3]+tx[4]]
def va_of(off):
    for nm,b,vs,ra,rs in secs:
        if ra<=off<ra+rs: return b+(off-ra)
def str_at(va):
    o=None
    for nm,b,vs,ra,rs in secs:
        if b<=va<b+max(vs,rs): o=ra+(va-b); break
    if o is None: return None
    e=d.find(b'\0',o,o+120)
    try: s=d[o:e].decode('ascii')
    except: return None
    return s if re.fullmatch(r'(?:[a-z][a-z0-9_]*\.)+[A-Z][A-Za-z0-9_]*',s) else None
seen={}; out=[]
for m in re.finditer(rb'\x48\x8d\x05(....)',tb,re.S):
    disp=struct.unpack('<i',m.group(1))[0]
    va=va_of(tx[3]+m.end())+disp
    s=str_at(va)
    if not s: continue
    out.append((va_of(tx[3]+m.start()),s))
    seen.setdefault(s,va_of(tx[3]+m.start()))
with open('out/class_table.tsv','w',encoding='utf-8') as f:
    for i,(a,s) in enumerate(out): f.write('%d\t%s\t0x%x\n'%(i,s,a))
print('类名 lea 指令 %d 条，去重类 %d 个'%(len(out),len(seen)))
inv=set()
for l in open('out/classes.tsv',encoding='utf-8'):
    pkg,cls,_,_=l.rstrip('\n').split('\t'); inv.add(('%s.%s'%(pkg,cls)).lstrip('.'))
extra=[k for k in seen if k not in inv]
print('清单里没有、但二进制里有 lea 的类 %d 个'%len(extra))
print('样例:',sorted(extra)[:8])
