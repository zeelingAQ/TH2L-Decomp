#!/usr/bin/env python3
"""从官方 exe 的字符串池里恢复「每个类的方法声明顺序」。
关键事实：pkg.Class.method 这些串不在代码里被直接引用（refs=0），它们连续存放在
.rdata 的一个池子里，且**按类聚集、类内保持源码/注册顺序**。顺序对 hxcpp 的
成员注册表（vtable 布局）是有意义的，所以这个顺序比字母序更接近官方源码。
输出 out/pool_order.tsv: pkg<TAB>Class<TAB>index<TAB>method
"""
import re,struct,os,collections
EXE=os.environ.get('EXE','/home/user/official_exe/FreakEngine.exe')
d=open(EXE,'rb').read()
NAME=re.compile(r'^((?:[a-z][a-z0-9_]*\.)+[A-Z][A-Za-z0-9_]*)\.([A-Za-z_$][A-Za-z0-9_$]*)$')
rows=[]
for chunk in d.split(b'\x00'):
    if not (8<=len(chunk)<=200): continue
    try: s=chunk.decode('ascii')
    except UnicodeDecodeError: continue
    m=NAME.match(s)
    if m: rows.append((m.group(1),m.group(2)))
seen=set(); order=collections.OrderedDict(); cls=collections.defaultdict(list)
for c,m in rows:
    if (c,m) in seen: continue
    seen.add((c,m)); cls[c].append(m)
with open('out/pool_order.tsv','w',encoding='utf-8') as f:
    for c,ms in cls.items():
        pkg='.'.join(c.split('.')[:-1]); name=c.split('.')[-1]
        for i,m in enumerate(ms): f.write('%s\t%s\t%d\t%s\n'%(pkg,name,i,m))
print('类',len(cls),'方法',sum(len(v) for v in cls.values()))
for c in ['backend.Paths','editor.ChartEditorAPI','gameplay.PlayState']:
    print(' ',c,'->',cls.get(c,[])[:8],'...' if len(cls.get(c,[]))>8 else '')
