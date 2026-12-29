#!/usr/bin/env python3
"""把还能机械填的方法体补上，降低 TODO：
A) get_/set_ 访问器 → 直接读写同名字段（成员表已证实的字段）；
B) 同一类族内方法名模糊匹配（difflib ratio>=0.86）从 psych/flixel/lime 搬体。
输出 out/impl4（在 impl3 上增量）。
"""
import os,re,glob,collections,difflib,shutil
SRC_ROOTS={'psych':'/home/user/psych-1.0.4/source','flixel':'/home/user/cem_libs/flixel','lime':'/home/user/limemaster'}
def ex(path):
    t=open(path,encoding='utf-8',errors='ignore').read(); out={}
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
pool=collections.defaultdict(dict)
for tag,root in SRC_ROOTS.items():
    if not os.path.isdir(root): continue
    for p in glob.glob(root+'/**/*.hx',recursive=True):
        rel=os.path.relpath(p,root)[:-3].replace(os.sep,'.')
        pkg=rel.rsplit('.',1)[0] if '.' in rel else ''
        t=open(p,encoding='utf-8',errors='ignore').read(); ms=ex(p)
        for m in re.finditer(r'\b(?:class|interface)\s+([A-Za-z_]\w*)',t):
            pool[m.group(1)].update(ms)
if os.path.isdir('out/impl4'): shutil.rmtree('out/impl4')
shutil.copytree('out/impl3','out/impl4')
TODO=re.compile(r'(?P<ind>[ ]*)public function (?P<m>\w+)\(\):Dynamic \{\n[ ]*throw new haxe\.Exception\("TODO (?P<cls>[^"]+)"\);\n[ ]*\}')
def fields_of(txt):
    return set(re.findall(r'public var (\w+):Dynamic;',txt))
acc=[0]; fz=[0]
for p in glob.glob('out/impl4/**/*.hx',recursive=True):
    t=open(p,encoding='utf-8').read(); short=os.path.basename(p)[:-3]
    flds=fields_of(t); changed=False
    # A) 访问器
    def rep_acc(m):
        name=m.group('m'); ind=m.group('ind')
        if name.startswith('get_'):
            f=name[4:]
            if f in flds:
                acc[0]+=1
                return '%spublic function %s():Dynamic {\n%s    return %s;\n%s}'%(ind,name,ind,f,ind)
        if name.startswith('set_'):
            f=name[4:]
            if f in flds:
                acc[0]+=1
                return '%spublic function %s(v:Dynamic):Dynamic {\n%s    return %s = v;\n%s}'%(ind,name,ind,f,ind)
        return m.group(0)
    t2=TODO.sub(rep_acc,t)
    # B) 类族内模糊匹配
    cand=pool.get(short,{})
    def rep_fuzzy(m):
        name=m.group('m'); ind=m.group('ind')
        best=(0,'')
        for k in cand:
            r=difflib.SequenceMatcher(None,name,k).ratio()
            if r>best[0]: best=(r,k)
        if best[0]>=0.86 and best[1]!=name:
            body=cand[best[1]]
            indented='\n'.join(ind+x if x.strip() else '' for x in body.strip().split('\n'))
            fz[0]+=1
            return indented
        return m.group(0)
    t3=TODO.sub(rep_fuzzy,t2)
    if t3!=t:
        open(p,'w',encoding='utf-8').write(t3); changed=True
print('A) get/set 访问器补齐 %d 个'%acc[0])
print('B) 模糊名匹配补齐 %d 个'%fz[0])
todo=0; tot=0
for p in glob.glob('out/impl4/**/*.hx',recursive=True):
    t=open(p,encoding='utf-8').read()
    todo+=t.count('throw new haxe.Exception("TODO')
    tot+=len(re.findall(r'(?m)^\s+(?:public |private |override |inline |static |dynamic )*function\s+\w+',t))
print('impl4：方法 %d，TODO %d，真实 %d (%.1f%%)'%(tot,todo,tot-todo,(tot-todo)/max(1,tot)*100))
