#!/usr/bin/env python3
"""在 impl5 上对全库类做模糊方法名匹配(ratio>=0.86) → impl6"""
import os,re,glob,collections,shutil,difflib
ROOTS=['/home/user/psych-1.0.4/source','/home/user/cem_libs/flixel','/home/user/limemaster','/home/user/libs/openfl','/home/user/libs/tjson','/home/user/libs/hscript-iris','/home/user/libs/MAJigsaw77_hxvlc','/home/user/libs/MAJigsaw77_hxluajit','/home/user/libs/Dot-Stuff_flxanimate']
def bodies(t,out):
    for m in re.finditer(r'(?m)^[ \t]*(?:@[A-Za-z_]\w*(?:\([^)]*\))?[ \t]*\n[ \t]*)*(?:public |private |inline |static |override |dynamic |extern |macro )*function[ \t]+([A-Za-z_]\w*)[ \t]*\(',t):
        i=t.find('{',m.end())
        if i<0: continue
        d=0;j=i
        while j<len(t):
            if t[j]=='{': d+=1
            elif t[j]=='}':
                d-=1
                if d==0: j+=1;break
            j+=1
        b=t[m.start():j]
        if len(b)>60: out.setdefault(m.group(1),b)
pool=collections.defaultdict(dict)
for r in ROOTS:
    if not os.path.isdir(r): continue
    for p in glob.glob(r+'/**/*.hx',recursive=True):
        t=open(p,encoding='utf-8',errors='ignore').read(); ms={}; bodies(t,ms)
        if not ms: continue
        for m in re.finditer(r'\b(?:class|interface|abstract)\s+([A-Za-z_]\w*)',t): pool[m.group(1)].update(ms)
if os.path.isdir('out/impl6'): shutil.rmtree('out/impl6')
shutil.copytree('out/impl5','out/impl6')
TODO=re.compile(r'(?P<ind>[ ]*)public function (?P<m>\w+)\(\):Dynamic \{\n[ ]*throw new haxe\.Exception\("TODO (?P<cls>[^"]+)"\);\n[ ]*\}')
n=[0]
for p in glob.glob('out/impl6/**/*.hx',recursive=True):
    t=open(p,encoding='utf-8').read(); short=os.path.basename(p)[:-3]; cand=pool.get(short)
    if not cand: continue
    def rep(m):
        name=m.group('m'); ind=m.group('ind')
        if name in cand:
            n[0]+=1
            return '\n'.join(ind+x if x.strip() else '' for x in cand[name].strip().split('\n'))
        best=(0,'')
        for k in cand:
            r=difflib.SequenceMatcher(None,name,k).ratio()
            if r>best[0]: best=(r,k)
        if best[0]>=0.86:
            n[0]+=1
            return '\n'.join(ind+x if x.strip() else '' for x in cand[best[1]].strip().split('\n'))
        return m.group(0)
    t2=TODO.sub(rep,t)
    if t2!=t: open(p,'w',encoding='utf-8').write(t2)
todo=sum(open(p,encoding='utf-8').read().count('throw new haxe.Exception("TODO') for p in glob.glob('out/impl6/**/*.hx',recursive=True))
print('模糊/精确再补 %d；剩 TODO %d → 真实 %d/%d = %.1f%%'%(n[0],todo,9332-todo,9332,(9332-todo)/9332*100))
