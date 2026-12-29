#!/usr/bin/env python3
"""按 out/coverage.tsv 生成 Haxe 骨架：整类缺失的生成完整类，部分缺失的只列缺失方法。
用法: python3 03_skeleton.py [--author-only]
输出: skeletons/<pkg>/<Class>.hx 与 skeletons/INDEX.md
"""
import os,sys,collections
AUTHOR={'backend','states','editor','editor_','gameplay','objects','chart','events','options','debug',
        'psychlua','th2l','com','logs','defines','macro','substates','cutscenes','shaders','sys','t'}
author_only='--author-only' in sys.argv
# 官方声明顺序（pool_order.tsv）：类内方法顺序即 hxcpp 注册顺序，骨架按它排
ordmap={}
try:
    for l in open('out/pool_order.tsv',encoding='utf-8'):
        pkg,cls,i,m=l.rstrip('\n').split('\t')
        ordmap.setdefault('%s.%s'%(pkg,cls),{})[m]=int(i)
except FileNotFoundError:
    pass
def sortk(c):
    om=ordmap.get(c,{})
    return lambda m:(om.get(m,10**6),m)
rows=[]
for l in open('out/coverage.tsv',encoding='utf-8'):
    c,a,b,n,miss=l.rstrip('\n').split('\t')
    rows.append((c,int(a),int(b),int(n),[m for m in miss.split(',') if m]))
rows=[(c,a,b,n,sorted(mm,key=sortk(c))) for c,a,b,n,mm in rows]
rows=[r for r in rows if r[3]>0]
if author_only: rows=[r for r in rows if r[0].split('.')[0] in AUTHOR]
doc=collections.defaultdict(list)
for c,a,b,n,miss in sorted(rows):
    parts=c.split('.'); cls=parts[-1]; pkg='.'.join(parts[:-1])
    doc[pkg].append((cls,a,b,n,miss))
os.makedirs('skeletons',exist_ok=True)
total=0
for pkg,items in sorted(doc.items()):
    d=os.path.join('skeletons',*pkg.split('.')) if pkg else 'skeletons'
    os.makedirs(d,exist_ok=True)
    for cls,a,b,n,miss in items:
        total+=len(miss)
        L=['package %s;'%pkg,'',
           '// 反编译骨架：类/方法名取自官方 FreakEngine.exe 反射字符串（官方该 tua 类 %d 个方法名，我方已有 %d 个）'%(a,b),
           '// 缺 %d 个：%s'%(n,', '.join(miss)),
           '// 方法体/参数/返回类型未知，需读反汇编或按 psych 语义重写。','']
        if b==0:
            L+=['class %s {'%cls]
        else:
            L+=['// 该类我方已存在（缺上面这些方法），请把它们补进现有文件，而不是新建类。',
                'class %s {'%cls]
        for m in miss:
            L.append('    public function %s():Dynamic {'%m)
            L.append('        throw new haxe.Exception("TODO %s.%s");'%(cls,m))
            L.append('    }')
            L.append('')
        L.append('}')
        open(os.path.join(d,cls+'.hx'),'w',encoding='utf-8').write('\n'.join(L)+'\n')
with open('skeletons/INDEX.md','w',encoding='utf-8') as f:
    f.write('# 反编译骨架索引\n\n按 `out/coverage.tsv`（官方 874 类 / 9332 方法名 vs 我方 exe）生成。\n\n')
    f.write('| 包 | 类 | 官方方法数 | 我方已有 | 缺 | 类型 |\n|---|---|---|---|---|---|\n')
    for pkg,items in sorted(doc.items()):
        for cls,a,b,n,miss in sorted(items,key=lambda x:-x[3]):
            f.write('| %s | %s | %d | %d | %d | %s |\n'%(pkg,cls,a,b,n,'整类缺失' if b==0 else '补方法'))
print('生成类文件 %d，占位方法 %d'%(sum(len(v) for v in doc.values()),total))
for pkg,items in sorted(doc.items(),key=lambda kv:-sum(x[3] for x in kv[1]))[:6]:
    print('  %-12s %2d 类  %3d 方法'%(pkg,len(items),sum(x[3] for x in items)))
