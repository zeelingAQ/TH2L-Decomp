#!/usr/bin/env python3
"""稳健版搬体：池内同名方法首次命中即保留，排除 externs 目录 → impl10"""
import os,re,glob,collections,shutil
ROOTS=['/home/user/psych-1.0.4/source','/home/user/cem_libs/flixel','/home/user/limemaster','/home/user/libs/openfl','/home/user/libs/tjson','/home/user/libs/hscript-iris','/home/user/libs/MAJigsaw77_hxvlc','/home/user/libs/MAJigsaw77_hxluajit','/home/user/libs/Dot-Stuff_flxanimate','/home/user/libs/haxe_repo/std']
SIG=re.compile(r'(?m)^[ \t]*(?:@[\w.:]+(?:\([^)]*\))?[ \t]*)*(?:public |private |inline |static |override |dynamic |extern |macro )[public private inline static override dynamic extern macro ]*function[ \t]+([A-Za-z_]\w*)[ \t]*\(')
def bodies(t):
    out={}
    for m in SIG.finditer(t):
        j=m.end(); d=1
        while j<len(t) and d>0:
            if t[j]=='(': d+=1
            elif t[j]==')': d-=1
            j+=1
        k=j
        while k<len(t) and t[k] in ' \t\r\n': k+=1
        if k<len(t) and t[k]=='{':
            dep=0;e=k
            while e<len(t):
                if t[e]=='{': dep+=1
                elif t[e]=='}':
                    dep-=1
                    if dep==0: e+=1;break
                e+=1
            if dep!=0: continue
            b=t[m.start():e]
        else:
            e=t.find('\n\n',k)
            if e<0: e=len(t)
            b=t[m.start():e]
            if b.count('{')!=b.count('}'): continue
        if len(b)>50: out.setdefault(m.group(1),b)
    return out
pool=collections.defaultdict(dict)
for r in ROOTS:
    if not os.path.isdir(r): continue
    for p in glob.glob(r+'/**/*.hx',recursive=True):
        if '/lib/' in p and 'flash-externs' in p: continue
        t=open(p,encoding='utf-8',errors='ignore').read()
        ms=bodies(t)
        if not ms: continue
        for m in re.finditer(r'\b(?:class|interface|abstract)\s+([A-Za-z_]\w*)',t):
            d=pool[m.group(1)]
            for k,v in ms.items(): d.setdefault(k,v)
print('类',len(pool),'方法条目',sum(len(v) for v in pool.values()))
if os.path.isdir('out/impl10'): shutil.rmtree('out/impl10')
shutil.copytree('out/impl9','out/impl10')
TODO=re.compile(r'(?P<ind>[ ]*)public function (?P<m>\w+)\(\):Dynamic \{\n[ ]*throw new haxe\.Exception\("TODO (?P<cls>[^"]+)"\);\n[ ]*\}')
n=[0]
for p in glob.glob('out/impl10/**/*.hx',recursive=True):
    t=open(p,encoding='utf-8').read(); short=os.path.basename(p)[:-3]; cand=pool.get(short)
    if not cand: continue
    def rep(m):
        nm=m.group('m'); ind=m.group('ind')
        if nm in cand:
            n[0]+=1
            return '\n'.join(ind+x if x.strip() else '' for x in cand[nm].strip().split('\n'))
        return m.group(0)
    t2=TODO.sub(rep,t)
    if t2!=t: open(p,'w',encoding='utf-8').write(t2)
todo=sum(open(p).read().count('throw new haxe.Exception("TODO') for p in glob.glob('out/impl10/**/*.hx',recursive=True))
print('补 %d；剩 TODO %d → 真实 %d/%d = %.1f%%'%(n[0],todo,9332-todo,9332,(9332-todo)/9332*100))
