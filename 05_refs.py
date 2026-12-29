#!/usr/bin/env python3
"""在官方 exe 的 .text 里找「引用某个字符串 VA」的 RIP 相对指令，用于定位方法注册/使用点。
不依赖符号表：扫 lea/mov r64,[rip+disp32] 两种编码，算目标地址，命中即记录。
输出 out/refs.tsv: 名字<TAB>字符串VA<TAB>引用数<TAB>前5个代码VA
"""
import re,struct,os,sys,collections
EXE=os.environ.get('EXE','/home/user/official_exe/FreakEngine.exe')
d=open(EXE,'rb').read()
pe=struct.unpack_from('<I',d,0x3c)[0]; nsec=struct.unpack_from('<H',d,pe+6)[0]
optsz=struct.unpack_from('<H',d,pe+20)[0]; base=struct.unpack_from('<Q',d,pe+24+24)[0]
secs=[];o=pe+24+optsz
for i in range(nsec):
    nm=d[o:o+8].rstrip(b'\0').decode('latin1'); vs,va,rs,ra=struct.unpack_from('<IIII',d,o+8)
    secs.append((nm,base+va,vs,ra,rs)); o+=40
def sec(name):
    for s in secs:
        if s[0]==name: return s
    raise SystemExit('no section '+name)
def va_of(off):
    for n,b,vs,ra,rs in secs:
        if ra<=off<ra+rs: return b+(off-ra)
    return None
def off_of(va):
    for n,b,vs,ra,rs in secs:
        if b<=va<b+max(vs,rs): return ra+(va-b)
    return None
tx=sec('.text'); tb=d[tx[3]:tx[3]+tx[4]]
pat=re.compile(rb'(?:[\x40-\x4f])?[\x8d\x8b][\x05\x0d\x15\x1d\x25\x2d\x35\x3d]')
refs=collections.defaultdict(list)
n=0
for m in pat.finditer(tb):
    i=m.start(); b0=tb[i]
    rex = 0x40<=b0<=0x4f
    op_off = i+1 if rex else i
    insn_len = 7 if rex else 6
    disp_off = op_off+2
    if disp_off+4>len(tb): continue
    disp=struct.unpack_from('<i',tb,disp_off)[0]
    end_va=va_of(tx[3]+i+insn_len)
    if end_va is None: continue
    tgt=end_va+disp
    refs[tgt].append(va_of(tx[3]+i)); n+=1
print('扫到 rip 相对引用',n,'个不同目标',len(refs))
# 名字串地址表：从清单反查
names={}
if os.path.exists('out/methods.tsv'):
    for l in open('out/methods.tsv',encoding='utf-8'):
        _p=l.rstrip('\n').split('\t'); full=_p[0]+'.'+_p[1] if len(_p)>1 else _p[0]
        va=None
        b=full.encode()+b'\x00'
        idx=d.find(b)
        if idx>=0: va=va_of(idx)
        if va: names[full]=va
os.makedirs('out',exist_ok=True)
hit=0
with open('out/refs.tsv','w',encoding='utf-8') as f:
    for full,va in sorted(names.items()):
        r=refs.get(va,[])
        if r: hit+=1
        f.write('%s\t0x%x\t%d\t%s\n'%(full,va,len(r),' '.join(hex(x) for x in r[:5])))
print('清单里能在 .text 找到引用的方法名',hit,'/',len(names))
