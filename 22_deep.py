#!/usr/bin/env python3
"""扩充源码库(openfl/tjson/hscript/hxvlc/hxluajit/flxanimate)后再做精确方法名搬体 → impl5"""
import os,re,glob,collections,shutil,difflib
ROOTS={
 'psych':'/home/user/psych-1.0.4/source',
 'flixel':'/home/user/cem_libs/flixel',
 'lime':'/home/user/limemaster',
 'openfl':'/home/user/libs/openfl',
 'tjson':'/home/user/libs/tjson',
 'hscript':'/home/user/libs/hscript-iris',
 'hxvlc':'/home/user/libs/MAJigsaw77_hxvlc',
 'hxluajit':'/home/user/libs/MAJigsaw77_hxluajit',
 'flxanimate':'/home/user/libs/Dot-Stuff_flxanimate',
}
def bodies(path):
    t=open(path,encoding='utf-8',errors='ignore').read(); out={}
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
    return out
pool=collections.defaultdict(dict)
stat=collections.Counter()
for tag,root in ROOTS.items():
    if not os.path.isdir(root): print('缺',tag); continue
    for p in glob.glob(root+'/**/*.hx',recursive=True):
        t=open(p,encoding='utf-8',errors='ignore').read()
        ms=bodies(p); stat[tag]+=1
        for m in re.finditer(r'\b(?:class|interface|abstract)\s+([A-Za-z_]\w*)',t):
            pool[m.group(1)].update(ms)
print('源码库:',dict(stat),'类名条数:',len(pool))
if os.path.isdir('out/impl5'): shutil.rmtree('out/impl5')
shutil.copytree('out/impl4','out/impl5')
TODO=re.compile(r'(?P<ind>[ ]*)public function (?P<m>\w+)\(\):Dynamic \{\n[ ]*throw new haxe\.Exception\("TODO (?P<cls>[^"]+)"\);\n[ ]*\}')
cnt=collections.Counter()
for p in glob.glob('out/impl5/**/*.hx',recursive=True):
    t=open(p,encoding='utf-8').read(); short=os.path.basename(p)[:-3]; cand=pool.get(short,{})
    if not cand: continue
    def rep(m):
        n=m.group('m'); ind=m.group('ind')
        if n in cand:
            body='\n'.join(ind+x if x.strip() else '' for x in cand[n].strip().split('\n'))
            cnt[short]+=1
            return body
        return m.group(0)
    t2=TODO.sub(rep,t)
    if t2!=t: open(p,'w',encoding='utf-8').write(t2)
print('精确补齐 %d 个方法，涉及 %d 个类'%(sum(cnt.values()),len(cnt)))
todo=0
for p in glob.glob('out/impl5/**/*.hx',recursive=True):
    todo+=open(p,encoding='utf-8').read().count('throw new haxe.Exception("TODO')
print('剩 TODO %d / 9332 = 真实 %d (%.1f%%)'%(todo,9332-todo,(9332-todo)/9332*100))
print('补得最多:',cnt.most_common(8))
