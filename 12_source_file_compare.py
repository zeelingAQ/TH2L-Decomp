#!/usr/bin/env python3
"""按源码文件粒度对比：psych 1.0.4 每个 .hx 与官方 exe 里的类/方法名证据逐文件判级。
判级规则（只看官方二进制里能取到的名字，不含方法体）：
  exact        官方有该类，方法名集合完全相同
  official_sub 官方方法全在文件里，文件多出方法（作者删过）
  file_sub     文件方法全在官方，官方多出方法（作者新增）
  overlap      两边各有独有方法
  absent       官方无此类（作者删掉或改名）
"""
import glob,os,re,collections,json
SRC='/home/user/psych-1.0.4/source'
off={}
for l in open('out/classes_merged.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    off[p[0]+'.'+p[1]]=set(x for x in p[3].split(',') if x)
rows=[]
for p in sorted(glob.glob(SRC+'/**/*.hx',recursive=True)):
    rel=os.path.relpath(p,SRC)[:-3].replace(os.sep,'.')
    pkg=rel.rsplit('.',1)[0] if '.' in rel else ''
    t=open(p,encoding='utf-8',errors='ignore').read()
    lines=t.count('\n')+1
    classes=re.findall(r'\b(?:class|interface)\s+([A-Za-z_]\w*)',t)
    fms=set(re.findall(r'\bfunction\s+([A-Za-z_]\w*)\s*\(',t))
    verdicts=[]
    for c in classes:
        fq=(pkg+'.' if pkg else '')+c
        if fq not in off: verdicts.append('absent'); continue
        o=off[fq]
        if o==fms: verdicts.append('exact')
        elif o<=fms: verdicts.append('official_sub')
        elif fms<=o: verdicts.append('file_sub')
        else: verdicts.append('overlap')
    v=';'.join(verdicts) if verdicts else 'noclass'
    rows.append((rel,lines,len(classes),len(fms),v))
with open('out/source_files.tsv','w',encoding='utf-8') as f:
    f.write('file\tlines\tclasses\tmethods\tverdict\n')
    for r in rows: f.write('%s\t%d\t%d\t%d\t%s\n'%r)
cnt=collections.Counter()
for r in rows:
    for v in r[4].split(';'): cnt[v]+=1
print('psych 源文件 %d 个，%d 行'%(len(rows),sum(r[1] for r in rows)))
for k in ('exact','official_sub','file_sub','overlap','absent','noclass'):
    print('  %-13s %d 个类'%(k,cnt[k]))
ex=[r for r in rows if r[4]=='exact']
print('整文件方法名完全一致的源文件 %d 个，合计 %d 行'%(len(ex),sum(r[1] for r in ex)))
for r in ex[:8]: print('   ',r[0],r[1],'行')
