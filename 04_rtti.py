#!/usr/bin/env python3
"""从官方 exe 抽取 MSVC RTTI 类型描述符(.?AV...@@)，还原成 Haxe 类名。
MSVC 名字串形如 .?AVEditorGrid_obj@editor@@  → editor.EditorGrid
输出 out/rtti.tsv: haxe_name<TAB>cpp_raw<TAB>in_inventory(0/1)
"""
import re,os,collections
EXE=os.environ.get('EXE','/home/user/official_exe/FreakEngine.exe')
d=open(EXE,'rb').read()
pat=re.compile(rb'\.\?AV([A-Za-z0-9_@?$]{3,120}?)@@')
def decode(name:str):
    parts=name.split('@')
    cls=parts[0]; ns=[p for p in parts[1:] if p]
    if cls.endswith('_obj'): cls=cls[:-4]
    # hxcpp 生成的 C++ 名是 <HaxeClass>_obj；命名空间为 Haxe 包（可能没有）
    full='.'.join(list(reversed(ns))+[cls])
    return full.lstrip('.')
seen=collections.Counter()
for m in pat.finditer(d):
    seen[decode(m.group(1).decode('latin1'))]+=1
inv=set()
p='out/classes.tsv'
if os.path.exists(p):
    for l in open(p,encoding='utf-8'):
        pkg,cls,_,_=l.rstrip('\n').split('\t'); inv.add(('%s.%s'%(pkg,cls)).lstrip('.'))
os.makedirs('out',exist_ok=True)
with open('out/rtti.tsv','w',encoding='utf-8') as f:
    for k in sorted(seen): f.write('%s\t%d\t%d\n'%(k,seen[k],1 if k in inv else 0))
print('RTTI 类',len(seen),'其中在清单里',sum(1 for k in seen if k in inv))
print('样例:',[k for k in sorted(seen)[:6]])
