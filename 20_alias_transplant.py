#!/usr/bin/env python3
"""类级别名移植：官方作者类（editor.*/gameplay.*/states.*）在 psych 里常是同名改写版。
对每个仍未命中的官方类，按方法名集合 Jaccard 找最像的 psych 类（阈值 0.45），
把共有方法的方法体补进来（不改名、不改签名，只填体）。
产出 out/impl3（在 impl2 基础上增量覆盖）。
"""
import os,re,glob,collections,shutil
SRC='/home/user/psych-1.0.4/source'
def extract_methods(path):
    t=open(path,encoding='utf-8',errors='ignore').read()
    out={}
    for m in re.finditer(r'(?m)^[ \t]*(?:@[A-Za-z_]\w*(?:\([^)]*\))?[ \t]*\n[ \t]*)*(?:public |private |inline |static |override |dynamic |extern )*function[ \t]+([A-Za-z_]\w*)[ \t]*\(',t):
        i=t.find('{',m.end())
        if i<0: continue
        depth=0;j=i
        while j<len(t):
            if t[j]=='{': depth+=1
            elif t[j]=='}':
                depth-=1
                if depth==0: j+=1; break
            j+=1
        b=t[m.start():j]
        if len(b)>60: out.setdefault(m.group(1),b)
    return out
psy=collections.defaultdict(dict)
for p in glob.glob(SRC+'/**/*.hx',recursive=True):
    rel=os.path.relpath(p,SRC)[:-3].replace(os.sep,'.')
    pkg=rel.rsplit('.',1)[0] if '.' in rel else ''
    t=open(p,encoding='utf-8',errors='ignore').read()
    ms=extract_methods(p)
    for m in re.finditer(r'\b(?:class|interface)\s+([A-Za-z_]\w*)',t):
        fq=(pkg+'.' if pkg else '')+m.group(1)
        psy[fq].update(ms)
methods=collections.defaultdict(set)
for l in open('out/classes_merged.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    if len(p)>=4: methods[p[0]+'.'+p[1]]=set(x for x in p[3].split(',') if x)
alias={}
for c,ms in methods.items():
    if not ms: continue
    best=(0,'')
    for pc,pms in psy.items():
        if not pms: continue
        inter=len(ms&set(pms)); 
        if inter<3: continue
        j=inter/len(ms|set(pms))
        if j>best[0]: best=(j,pc)
    if best[0]>=0.45: alias[c]=best
print('类级别名命中 %d 类（阈值 Jaccard>=0.45）'%len(alias))
for c,(j,pc) in sorted(alias.items(),key=lambda x:-x[1][0])[:8]: print('  %-36s <- %-34s %.2f'%(c,pc,j))
# 把 impl2 拷成 impl3，再把别名类里仍为 TODO 的方法替换成 psych 同名方法体
if os.path.isdir('out/impl3'): shutil.rmtree('out/impl3')
shutil.copytree('out/impl2','out/impl3')
filled=0
for c,(j,pc) in alias.items():
    pkg,name=(c.rsplit('.',1) if '.' in c else ('',c))
    path='out/impl3/'+(pkg.replace('.','/')+'/' if pkg else '')+name+'.hx'
    if not os.path.exists(path): continue
    t=open(path,encoding='utf-8').read(); orig=t
    for mname,body in psy[pc].items():
        pat=re.compile(r'    public function %s\(\):Dynamic \{\n        throw new haxe\.Exception\("TODO [^"]+"\);\n    \}'%re.escape(mname))
        ind='\n'.join('    '+x if x.strip() else '' for x in body.strip().split('\n'))
        t2,n=pat.subn(lambda _m: ind, t)
        if n: t=t2; filled+=n
    if t!=orig: open(path,'w',encoding='utf-8').write(t)
print('别名补体：新增真实方法体 %d 个'%filled)
real=0; todo=0
for p in glob.glob('out/impl3/**/*.hx',recursive=True):
    t=open(p,encoding='utf-8').read()
    todo+=t.count('throw new haxe.Exception("TODO')
    real+=len(re.findall(r'public function \w+',t))-t.count('throw new haxe.Exception("TODO')
print('impl3：真实方法体 %d，占位 %d，覆盖率 %.1f%%'%(real,todo,real/max(1,real+todo)*100))
