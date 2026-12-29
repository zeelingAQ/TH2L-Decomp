#!/usr/bin/env python3
"""内容级证据：对每个 psych 源文件，把它里面的字符串字面量拿到官方 exe 里查存在性。
字面量是编译进二进制的，只有字面量全部命中，才能说“该文件内容与官方同源”。
"""
import glob,os,re
EXE='/home/user/official_exe/FreakEngine.exe'
d=open(EXE,'rb').read()
SRC='/home/user/psych-1.0.4/source'
rows=[]
for p in sorted(glob.glob(SRC+'/**/*.hx',recursive=True)):
    rel=os.path.relpath(p,SRC)[:-3].replace(os.sep,'.')
    t=open(p,encoding='utf-8',errors='ignore').read()
    lits=set()
    for m in re.finditer(r'"((?:[^"\\\n]|\\.){4,80})"',t): lits.add(m.group(1))
    for m in re.finditer(r"'((?:[^'\\\n]|\\.){4,80})'",t): lits.add(m.group(1))
    lits={l for l in lits if not l.startswith('@') and '\\n' not in l}
    if not lits: rows.append((rel,0,0,1.0,'noliteral')); continue
    hit=sum(1 for l in lits if l.encode('utf-8','ignore') in d)
    rows.append((rel,len(lits),hit,hit/len(lits),'ok'))
with open('out/source_literals.tsv','w',encoding='utf-8') as f:
    f.write('file\tliterals\thit\tratio\tnote\n')
    for r in rows: f.write('%s\t%d\t%d\t%.3f\t%s\n'%r)
tot=sum(r[1] for r in rows); hit=sum(r[2] for r in rows)
full=[r for r in rows if r[1]>=5 and r[3]>=0.999]
print('字面量总数 %d，命中 %d (%.1f%%)'%(tot,hit,hit/tot*100))
print('字面量 100%% 命中的源文件 %d / %d（有字面量的 %d）'%(len(full),len(rows),sum(1 for r in rows if r[1]>0)))
print('100%%命中文件合计行数: 需要再看文件行数——见 source_files.tsv')
for r in sorted(rows,key=lambda x:-x[1])[:6]: print('  %-40s %3d/%3d'%(r[0],r[2],r[1]))
