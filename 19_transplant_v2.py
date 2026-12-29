#!/usr/bin/env python3
"""方法体移植 v2：从多份本地源码（psych 1.0.4 / flixel / lime 等）按「类短名+方法名」搬真实方法体。
与 07 的区别：07 只对官方缺口做别名映射；本版把整个源码库建成 类短名->(方法->body) 索引，
支持精确全限定名优先、短名兜底，并记录来源，便于溯源。
输出 out/impl2/<pkg>/<Class>.hx、out/transplant2.tsv
"""
import os,re,glob,collections,json
SRC_ROOTS={
 'psych':'/home/user/psych-1.0.4/source',
 'flixel':'/home/user/cem_libs/flixel',
 'lime':'/home/user/limemaster',
}
def strip_comments(s):
    s=re.sub(r'/\*.*?\*/','',s,flags=re.S)
    return re.sub(r'//[^\n]*','',s)
def extract_methods(path):
    """返回 {method: body}；body 含函数头，括号配对截取。"""
    t=open(path,encoding='utf-8',errors='ignore').read()
    out={}
    for m in re.finditer(r'(?m)^[ \t]*(?:@[A-Za-z_]\w*(?:\([^)]*\))?[ \t]*\n[ \t]*)*(?:public |private |inline |static |override |dynamic |extern )*function[ \t]+([A-Za-z_]\w*)[ \t]*\(',t):
        name=m.group(1)
        # 从 function 关键字处开始做花括号配对
        i=t.find('{',m.end())
        if i<0: continue
        depth=0; j=i
        while j<len(t):
            c=t[j]
            if c=='{': depth+=1
            elif c=='}':
                depth-=1
                if depth==0: j+=1; break
            j+=1
        body=t[m.start():j]
        if len(body)>60: out.setdefault(name,body)
    return out
index=collections.defaultdict(dict)      # short -> {method: body}
full={}                                   # fq -> {method: body}
prov={}
for tag,root in SRC_ROOTS.items():
    if not os.path.isdir(root): continue
    for p in glob.glob(root+'/**/*.hx',recursive=True):
        rel=os.path.relpath(p,root)[:-3].replace(os.sep,'.')
        pkg=rel.rsplit('.',1)[0] if '.' in rel else ''
        t=open(p,encoding='utf-8',errors='ignore').read()
        ms=extract_methods(p)
        if not ms: continue
        for m in re.finditer(r'\b(?:class|interface)\s+([A-Za-z_]\w*)',t):
            fq=(pkg+'.' if pkg else '')+m.group(1)
            full.setdefault(fq,{}).update(ms)
            index[m.group(1)].update(ms)
            for k in ms: prov[(m.group(1),k)]=tag+':'+rel
print('源码库：全限定类 %d，短名类 %d，方法条目 %d'%(len(full),len(index),sum(len(v) for v in full.values())))
# 官方缺口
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
    if not m or not m[0].islower(): return False          # 大写开头=常量/枚举，不算字段
    if ('get_'+m) in ms or ('set_'+m) in ms: return True   # 有访问器 → 属性
    return False                                          # 否则只认真正带 get/set 的
os.makedirs('out/impl2',exist_ok=True)
rows=[];hit=0;miss=0;files=0
for c,mset in methods.items():
    short=c.split('.')[-1]
    pool={}
    if c in full: pool.update(full[c])
    pool.update(index.get(short,{}))
    seen=set(); fs=[]
    for m in members.get(c,[]):
        if is_field(c,m) and m not in seen: seen.add(m); fs.append(m)
    ms=order.get(c) or sorted(mset)
    pkg,name=(c.rsplit('.',1) if '.' in c else ('',c))
    d='out/impl2/'+pkg.replace('.','/') if pkg else 'out/impl2'
    os.makedirs(d,exist_ok=True)
    L=['package %s;'%pkg if pkg else '',
       '// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。','','class %s {'%name]
    if fs:
        L.append('    // ---- 字段（成员表实证，%d 个）----'%len(fs))
        for m in fs: L.append('    public var %s:Dynamic;'%m)
    L.append('')
    for m in ms:
        if m in pool:
            body='\n'.join('    '+x if x.strip() else '' for x in pool[m].strip().split('\n'))
            L.append(body); hit+=1
            rows.append((c,m,prov.get((short,m),'?')))
        else:
            L.append('    public function %s():Dynamic {'%m)
            L.append('        throw new haxe.Exception("TODO %s.%s");'%(c,m))
            L.append('    }'); miss+=1
    L.append('}')
    open(d+'/'+name+'.hx','w',encoding='utf-8').write('\n'.join(L)+'\n'); files+=1
with open('out/transplant2.tsv','w',encoding='utf-8') as f:
    f.write('class\tmethod\tsource\n')
    for r in rows: f.write('\t'.join(map(str,r))+'\n')
print('生成 %d 个类文件；真实方法体 %d，占位 %d，命中率 %.1f%%'%(files,hit,miss,hit/max(1,hit+miss)*100))
src=collections.Counter(r[2].split(':')[0] for r in rows)
print('来源分布:',dict(src))
