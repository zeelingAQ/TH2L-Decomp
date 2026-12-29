#!/usr/bin/env python3
"""从类名引用点反推 __register 函数，挖成员表 (名字串指针 + 长度立即数) 三元组。
hxcpp 的 __register 会用 lea 取每个成员名字串、再 mov 一个长度立即数，
所以「lea name / mov dword [..], len」成对出现，顺序即成员注册顺序。
用法: python3 09_register_mine.py <pkg.Class>
输出: out/register/<Class>.txt  (地址, 名字, 声明长度) + 反汇编片段
"""
import re,struct,sys,os
EXE=os.environ.get('EXE','/home/user/official_exe/FreakEngine.exe')
d=open(EXE,'rb').read()
pe=struct.unpack_from('<I',d,0x3c)[0]; nsec=struct.unpack_from('<H',d,pe+6)[0]
optsz=struct.unpack_from('<H',d,pe+20)[0]; base=struct.unpack_from('<Q',d,pe+24+24)[0]
secs=[];o=pe+24+optsz
for i in range(nsec):
    nm=d[o:o+8].rstrip(b'\0').decode('latin1'); vs,va,rs,ra=struct.unpack_from('<IIII',d,o+8)
    secs.append((nm,base+va,vs,ra,rs)); o+=40
def S(n): return [s for s in secs if s[0]==n][0]
tx=S('.text'); tb=d[tx[3]:tx[3]+tx[4]]
def va_of(off):
    for n,b,vs,ra,rs in secs:
        if ra<=off<ra+rs: return b+(off-ra)
def str_at(va):
    o=None
    for n,b,vs,ra,rs in secs:
        if b<=va<b+max(vs,rs): o=ra+(va-b); break
    if o is None: return None
    e=d.find(b'\0',o,max(o,o+120))
    try: return d[o:e].decode('ascii')
    except: return None
def func_range(addr):
    off=addr-tx[1]
    i=off
    # 往前找到 CC 填充，跳到填充之后（真正函数起点）
    while i>0:
        if tb[i]==0xCC:
            while i>0 and tb[i]==0xCC: i-=1
            return tx[1]+i+1
        i-=1
    return tx[1]
def mine(full):
    b=full.encode()+b'\x00'
    idx=d.find(b)
    if idx<0: return None
    nva=va_of(idx)
    # 找引用
    pat=re.compile(rb'(?:[\x40-\x4f])?[\x8d\x8b][\x05\x0d\x15\x1d\x25\x2d\x35\x3d]')
    refs=[]
    for m in pat.finditer(tb):
        i=m.start(); rex=0x40<=tb[i]<=0x4f; op=i+1 if rex else i; ln=7 if rex else 6
        if op+6>len(tb): continue
        disp=struct.unpack_from('<i',tb,op+2)[0]
        ev=va_of(tx[3]+i+ln)
        if ev is None: continue
        if ev+disp==nva: refs.append(tx[1]+i)
    if not refs: return nva,[],[]
    f0=func_range(refs[0]); fo=f0-tx[1]
    # 函数结束：下一个 0xCC 填充
    j=fo
    while j<len(tb):
        if tb[j]==0xCC and tb[j+1]==0xCC: break
        j+=1
    seg=tb[fo:j]
    ents=[]
    for m in re.finditer(rb'\x48\x8d\x05(....)',seg,re.S):
        disp=struct.unpack('<i',m.group(1))[0]
        tgt=tx[1]+fo+m.end()+disp
        s=str_at(tgt)
        if not s or len(s)>60: continue
        # 附近找 c7 85/45/05 ... imm32
        for mm in re.finditer(rb'\xc7[\x85\x45\x05](....)(....)',seg[m.end():m.end()+64],re.S):
            ln2=struct.unpack('<I',mm.group(2))[0]
            if 1<=ln2<=60: ents.append((tx[1]+fo+m.start(),s,ln2)); break
    return nva,refs,ents
full=sys.argv[1]
nva,refs,ents=mine(full)
print('%s 名字串 VA=%s 引用 %d 处'%(full,hex(nva) if nva else None,len(refs)))
print('挖到成员条目 %d 个'%len(ents))
os.makedirs('out/register',exist_ok=True)
if ents:
    with open('out/register/%s.txt'%full.split('.')[-1],'w',encoding='utf-8') as f:
        for a,s,l in ents: f.write('0x%x\t%s\t%d\t%s\n'%(a,s,l,'OK' if len(s)==l else 'len差%d'%(l-len(s))))
    for a,s,l in ents[:10]: print('  0x%x %-34s len=%d %s'%(a,s,l,'' if len(s)==l else '(长度不符)'))
