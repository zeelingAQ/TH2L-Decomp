#!/usr/bin/env python3
"""骨架 v2：字段(来自成员表) + 方法(官方声明顺序)。
字段判定：成员 m 在该类方法里存在 get_m / set_m / m。
输出 skeletons2/<pkg>/<Class>.hx 与 INDEX.md
"""
import collections,os,re
methods=collections.defaultdict(set)
for l in open('out/classes_merged.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    if len(p)>=4: methods[p[0]+'.'+p[1]]=set(x for x in p[3].split(',') if x)
order=collections.defaultdict(list)
for l in open('out/pool_order.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    if len(p)>=3: order[p[0]].append(p[2])
members=collections.defaultdict(list)
for l in open('out/class_members.tsv',encoding='utf-8'):
    p=l.rstrip('\n').split('\t')
    if len(p)>=3 and p[2]: members[p[0]]=p[2].split(',')
def is_field(c,m):
    ms=methods.get(c,set())
    return m in ms or ('get_'+m) in ms or ('set_'+m) in ms
os.makedirs('skeletons2',exist_ok=True)
idx=[];files=0;fld=0
for c,mem in members.items():
    fs=[m for m in mem if is_field(c,m)]
    ms=order.get(c) or sorted(methods.get(c,()))
    if not fs and not ms: continue
    pkg,name=c.rsplit('.',1) if '.' in c else ('',c)
    d='skeletons2/'+pkg.replace('.','/') if pkg else 'skeletons2'
    os.makedirs(d,exist_ok=True)
    lines=['package %s;'%pkg if pkg else '','// 骨架 v2（自动生成）：方法名与顺序来自官方 exe 的字符串池；字段来自成员表（get/set 校验）。',
           '// 方法体尚未恢复，占位为 throw。','','class %s {'%name]
    if fs:
        lines.append('    // ---- 字段（成员表实证，%d 个）----'%len(fs))
        for m in fs: lines.append('    public var %s:Dynamic;'%m)
        lines.append('')
    lines.append('    // ---- 方法（官方声明顺序，%d 个）----'%len(ms))
    for m in ms:
        lines.append('    public function %s():Dynamic {'%m)
        lines.append('        throw new haxe.Exception("TODO %s.%s");'%(c,m))
        lines.append('    }')
    lines.append('}')
    open(d+'/'+name+'.hx','w',encoding='utf-8').write('\n'.join(lines)+'\n')
    files+=1; fld+=len(fs)
    idx.append((c,len(fs),len(ms)))
idx.sort(key=lambda x:(-x[1],-x[2]))
with open('skeletons2/INDEX.md','w',encoding='utf-8') as f:
    f.write('# 骨架 v2 索引\n\n共 %d 个类，字段 %d 个，方法 %d 个。\n\n| 类 | 字段 | 方法 |\n|---|---|---|\n'%(files,fld,sum(i[2] for i in idx)))
    for c,a,b in idx: f.write('| `%s` | %d | %d |\n'%(c,a,b))
print('骨架 v2: %d 个类，字段 %d 个，方法 %d 个'%(files,fld,sum(i[2] for i in idx)))
print('字段最多的类:',[(c,a) for c,a,b in idx[:8]])
