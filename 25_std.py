#!/usr/bin/env python3
"""捕获表达式体(无花括号)方法，并在 impl6 上再补一轮 → impl7"""
import os,re,glob,collections,shutil
ROOTS=['/home/user/libs/haxe_repo/std','/home/user/psych-1.0.4/source','/home/user/cem_libs/flixel','/home/user/limemaster','/home/user/libs/openfl','/home/user/libs/tjson','/home/user/libs/hscript-iris','/home/user/libs/MAJigsaw77_hxvlc','/home/user/libs/MAJigsaw77_hxluajit','/home/user/libs/Dot-Stuff_flxanimate']
SIG=re.compile(r'(?m)^[ \t]*(?:@[A-Za-z_]\w*(?:\([^)]*\))?[ \t]*\n[ \t]*)*(?:public |private |inline |static |override |dynamic |extern |macro )[public private inline static override dynamic extern macro ]*function[ \t]+([A-Za-z_]\w*)[ \t]*\(')
def bodies(t):
    out={}
    for m in SIG.finditer(t):
        i=t.find('{',m.end())
        # 找参数表结束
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
            b=t[m.start():e]
        else:
            # 表达式体：到下一个空行为止
            e=t.find('\n\n',k)
            if e<0: e=len(t)
            b=t[m.start():e]
        name=m.group(1)
        if len(b.strip().split('\n'))>=2 or len(b)>50:
            out.setdefault(name,b)
    return out
pool=collections.defaultdict(dict)
for r in ROOTS:
    if not os.path.isdir(r): continue
    for p in glob.glob(r+'/**/*.hx',recursive=True):
        t=open(p,encoding='utf-8',errors='ignore').read()
        ms=bodies(t)
        if not ms: continue
        for m in re.finditer(r'\b(?:class|interface|abstract)\s+([A-Za-z_]\w*)',t): pool[m.group(1)].update(ms)
print('类名条数',len(pool),'总方法条目',sum(len(v) for v in pool.values()))
if os.path.isdir('out/impl8'): shutil.rmtree('out/impl8')
shutil.copytree('out/impl7','out/impl8')
TODO=re.compile(r'(?P<ind>[ ]*)public function (?P<m>\w+)\(\):Dynamic \{\n[ ]*throw new haxe\.Exception\("TODO (?P<cls>[^"]+)"\);\n[ ]*\}')
n=[0]
for p in glob.glob('out/impl8/**/*.hx',recursive=True):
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
todo=sum(open(p,encoding='utf-8').read().count('throw new haxe.Exception("TODO') for p in glob.glob('out/impl8/**/*.hx',recursive=True))
print('补齐 %d；剩 TODO %d → 真实 %d/%d = %.1f%%'%(n[0],todo,9332-todo,9332,(9332-todo)/9332*100))
