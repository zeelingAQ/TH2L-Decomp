#!/usr/bin/env python3
"""允许零修饰符(private by default)方法 → impl11"""
import os,re,glob,collections,shutil
ROOTS=['/home/user/psych-1.0.4/source','/home/user/libs/flixel_4.11.0','/home/user/libs/flixel_5.0.0','/home/user/libs/flixel_5.9.0','/home/user/libs/flixel_addons','/home/user/libs/flixel_up','/home/user/cem_libs/flixel','/home/user/libs/Psych-Slice_linc_luajit-mobile','/home/user/libs/Alex-Haxe_linc_luajit','/home/user/libs/kittycathy233_linc_luajit','/home/user/libs/linc_luajit','/home/user/libs/lime_8.3.2','/home/user/libs/lime_8.0.0','/home/user/libs/lime_7.6.0','/home/user/limemaster','/home/user/libs/openfl_9.0.0','/home/user/libs/openfl_9.2.0','/home/user/libs/openfl_8.9.4','/home/user/libs/openfl','/home/user/libs/tjson','/home/user/libs/hscript-iris','/home/user/libs/MAJigsaw77_hxvlc','/home/user/libs/MAJigsaw77_hxluajit','/home/user/libs/Dot-Stuff_flxanimate','/home/user/libs/haxe_repo/std']
SIG=re.compile(r'(?m)^(?P<ind>[ \t]{0,2})(?:@[\w.:]+(?:\([^)]*\))?[ \t]*)*(?:(?:public|private|inline|static|override|dynamic|extern|macro)[ \t]+)*function[ \t]+([A-Za-z_]\w*)[ \t]*\(')
def bodies(t):
    out={}
    for m in SIG.finditer(t):
        j=m.end(); d=1
        while j<len(t) and d>0:
            if t[j]=='(': d+=1
            elif t[j]==')': d-=1
            j+=1
        k=j
        # 跳过返回类型 :Type（含泛型/箭头）
        rest=t[k:k+400]
        mm=re.match(r'\s*:\s*[A-Za-z_][\w.:<>,?=> \t\r\n\[\]]*?(?=[\s]*\{)',rest)
        if mm: k+=mm.end()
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
        if len(b)>50: out.setdefault(m.group(2),b)
    return out
pool=collections.defaultdict(dict)
for r in ROOTS:
    if not os.path.isdir(r): continue
    for p in glob.glob(r+'/**/*.hx',recursive=True):
        if 'flash-externs' in p: continue
        t=open(p,encoding='utf-8',errors='ignore').read()
        ms=bodies(t)
        if not ms: continue
        for m in re.finditer(r'\b(?:class|interface|abstract)\s+([A-Za-z_]\w*)',t):
            d=pool[m.group(1)]
            for k,v in ms.items(): d.setdefault(k,v)
print('类',len(pool),'方法条目',sum(len(v) for v in pool.values()))
if os.path.isdir('out/impl18'): shutil.rmtree('out/impl18')
shutil.copytree('out/impl10','out/impl18')
TODO=re.compile(r'(?P<ind>[ ]*)public function (?P<m>\w+)\(\):Dynamic \{\n[ ]*throw new haxe\.Exception\("TODO (?P<cls>[^"]+)"\);\n[ ]*\}')
n=[0]
for p in glob.glob('out/impl18/**/*.hx',recursive=True):
    t=open(p).read(); short=os.path.basename(p)[:-3]; cand=pool.get(short)
    if not cand: continue
    def rep(m):
        nm=m.group('m'); ind=m.group('ind')
        if nm in cand:
            n[0]+=1
            return '\n'.join(ind+x if x.strip() else '' for x in cand[nm].strip().split('\n'))
        return m.group(0)
    t2=TODO.sub(rep,t)
    if t2!=t: open(p,'w').write(t2)
todo=sum(open(p).read().count('throw new haxe.Exception("TODO') for p in glob.glob('out/impl18/**/*.hx',recursive=True))
print('补 %d；剩 TODO %d → 真实 %d/%d = %.1f%%'%(n[0],todo,9332-todo,9332,(9332-todo)/9332*100))
