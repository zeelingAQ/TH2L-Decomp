#!/usr/bin/env python3
"""对比「官方清单」与「我方 exe 清单」：类缺失 / 方法缺失。
用法: python3 02_coverage.py <我方exe> [官方classes.tsv]
输出: out/coverage.tsv (pkg.Class<TAB>官方方法数<TAB>我方方法数<TAB>缺失方法数<TAB>缺失方法)
     out/coverage_summary.txt
"""
import os,sys,collections,subprocess
OUR=sys.argv[1]; OFF=sys.argv[2] if len(sys.argv)>2 else 'out/classes.tsv'
def load_off(p):
    d={}
    for l in open(p,encoding='utf-8'):
        pkg,cls,n,ms=l.rstrip('\n').split('\t')
        d['%s.%s'%(pkg,cls) if pkg else cls]=set(x for x in ms.split(',') if x)
    return d
def load_our(exe):
    sys.argv=['x',exe]
    # 复用 01 的解析逻辑
    import importlib.util
    spec=importlib.util.spec_from_file_location('inv','01_inventory.py'); m=importlib.util.module_from_spec(spec)
    os.environ['EXE']=exe
    import io,contextlib
    spec.loader.exec_module(m)
    seen=set(); cls=collections.OrderedDict()
    for s in m.strings(exe):
        if not m.NAME.match(s): continue
        parts=s.split('.')
        if len(parts)>=3 and (parts[-1][0].islower() or parts[-1][0] in '_$'):
            c='.'.join(parts[:-1]); mm=parts[-1]
        else: c=s; mm=''
        cls.setdefault(c,set())
        if mm: cls[c].add(mm)
    return {c:set(v) for c,v in cls.items()}
off=load_off(OFF); our=load_our(OUR)
rows=[]
for c,ms in sorted(off.items()):
    o=our.get(c,set())
    miss=sorted(ms-o)
    rows.append((c,len(ms),len(o),len(miss),miss))
with open('out/coverage.tsv','w',encoding='utf-8') as f:
    for c,a,b,n,miss in rows:
        f.write('%s\t%d\t%d\t%d\t%s\n'%(c,a,b,n,','.join(miss)))
full=[r for r in rows if r[3]==0]; none=[r for r in rows if r[3]==r[1]]
part=[r for r in rows if 0<r[3]<r[1]]
def pkg(c): return c.split('.')[0]
byp=collections.Counter(pkg(r[0]) for r in rows if r[3])
tot=sum(r[1] for r in rows); hav=sum(r[2]-0 for r in rows)
with open('out/coverage_summary.txt','w',encoding='utf-8') as f:
    f.write('官方类 %d / 方法名 %d\n'%(len(rows),tot))
    f.write('完全覆盖(方法全有) %d 类；部分 %d 类；整类缺失 %d 类\n\n'%(len(full),len(part),len(none)))
    f.write('按包统计 缺方法数:\n')
    for k,v in byp.most_common(): f.write('%-20s %5d\n'%(k,v))
print('官方类',len(rows),'方法名',tot)
print('完全覆盖',len(full),'部分',len(part),'整类缺失',len(none))
print('缺方法总数',sum(r[3] for r in rows))
print(open('out/coverage_summary.txt',encoding='utf-8').read()[:600])
