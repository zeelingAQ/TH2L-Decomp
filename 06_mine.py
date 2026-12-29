#!/usr/bin/env python3
"""逐方法反汇编取证：
1) 用 05 的引用地址，向前找最近的函数起点（MSVC 用 0xCC 填充对齐）；
2) 截取整个函数区间，用 objdump 反汇编成 out/asm/<pkg>/<Class>.<method>.asm；
3) 扫描函数体内对已知字符串的 RIP 相对引用，列出它用到的字符串（行为线索）；
4) 汇总 out/methods_index.tsv: 方法<TAB>函数地址<TAB>大小<TAB>字符串数<TAB>字符串前5个
用法: python3 06_mine.py [pkg1 pkg2 ...]
"""
import os,re,struct,subprocess,sys,collections
EXE=os.environ.get('EXE','/home/user/official_exe/FreakEngine.exe')
d=open(EXE,'rb').read()
pe=struct.unpack_from('<I',d,0x3c)[0]; nsec=struct.unpack_from('<H',d,pe+6)[0]
optsz=struct.unpack_from('<H',d,pe+20)[0]; base=struct.unpack_from('<Q',d,pe+24+24)[0]
secs=[];o=pe+24+optsz
for i in range(nsec):
    nm=d[o:o+8].rstrip(b'\0').decode('latin1'); vs,va,rs,ra=struct.unpack_from('<IIII',d,o+8)
    secs.append((nm,base+va,vs,ra,rs)); o+=40
def sec(n):
    for s in secs:
        if s[0]==n: return s
def va_of(off):
    for n,b,vs,ra,rs in secs:
        if ra<=off<ra+rs: return b+(off-ra)
tx=sec('.text'); tb=d[tx[3]:tx[3]+tx[4]]; tva=tx[1]; tra=tx[3]
# 函数起点：0xCC 填充之后的第一个非 CC 字节
starts=[]
i=0
while i<len(tb):
    if tb[i]==0xCC:
        j=i
        while j<len(tb) and tb[j]==0xCC: j+=1
        if j<len(tb) and (j-i)>=1: starts.append(j)
        i=j
    else: i+=1
starts.sort()
print('候选函数起点',len(starts))
def func_of(addr):
    off=addr-tva
    lo,hi=0,len(starts)-1; best=None
    while lo<=hi:
        mid=(lo+hi)//2
        if starts[mid]<=off: best=starts[mid]; lo=mid+1
        else: hi=mid-1
    if best is None: return None
    k=starts.index(best) if False else None
    # 结束点
    import bisect
    idx=bisect.bisect_right(starts,best)
    end=starts[idx] if idx<len(starts) else len(tb)
    return tva+best, tva+end
# 已知字符串 VA 表（类名/方法名/任意可打印串）
strva={}
for m in re.finditer(rb'[ -~]{4,120}\x00',d):
    va=va_of(m.start())
    if va: strva[va]=m.group()[:-1]
print('已知字符串',len(strva))
# 读 refs.tsv
targets=collections.defaultdict(list)
for l in open('out/refs.tsv',encoding='utf-8'):
    name,va,cnt,addrs=l.rstrip('\n').split('\t')
    if int(cnt): targets[name]=[int(x,16) for x in addrs.split()]
pkgs=sys.argv[1:]
miss=collections.defaultdict(list)
for l in open('out/coverage.tsv',encoding='utf-8'):
    c,a,b,n,ms=l.rstrip('\n').split('\t')
    p=c.split('.')[0]
    if pkgs and p not in pkgs: continue
    for m in [x for x in ms.split(',') if x]:
        miss[p].append('%s.%s'%(c,m))
os.makedirs('out/asm',exist_ok=True)
rows=[]; done=0
for p,names in sorted(miss.items()):
    od=os.path.join('out/asm',p); os.makedirs(od,exist_ok=True)
    for full in sorted(names):
        addrs=targets.get(full)
        if not addrs: continue
        r=func_of(addrs[0])
        if not r: continue
        s,e=r
        if e-s>6000 or e<=s: continue
        co=os.path.join(od,full.replace(p+'.','')+'.asm')
        try:
            out=subprocess.run(['objdump','-D','-b','pei-x86-64','-M','intel',
                '--start-address=0x%x'%s,'--stop-address=0x%x'%e,EXE],
                capture_output=True,text=True,timeout=60).stdout
        except Exception: continue
        if not out.strip(): continue
        # 函数体内引用的字符串
        seg=d[s-tva+tra:e-tva+tra]
        used=[]
        for m in re.finditer(rb'(?:[\x40-\x4f])?[\x8d\x8b][\x05\x0d\x15\x1d\x25\x2d\x35\x3d]',seg):
            i=m.start(); rex=0x40<=seg[i]<=0x4f; op=i+1 if rex else i
            ln=7 if rex else 6
            if op+6>len(seg): continue
            disp=struct.unpack_from('<i',seg,op+2)[0]
            tgt=(tva+(s-tva)+i+ln)+disp
            if tgt in strva: used.append(strva[tgt].decode('latin1'))
        open(co,'w').write('; %s  func=%#x size=%d  strings=%d\n%s'%(full,s,e-s,len(used),out))
        rows.append((full,s,e-s,len(used),used[:6])); done+=1
with open('out/methods_index.tsv','w',encoding='utf-8') as f:
    for full,s,sz,ns,used in sorted(rows):
        f.write('%s\t0x%x\t%d\t%d\t%s\n'%(full,s,sz,ns,','.join(used)))
print('已反汇编方法数',done,'总字节',sum(r[2] for r in rows))
for r in sorted(rows,key=lambda x:-x[2])[:5]:
    print('  %-46s size=%5d strings=%d %s'%(r[0],r[2],r[3],r[4][:3]))
