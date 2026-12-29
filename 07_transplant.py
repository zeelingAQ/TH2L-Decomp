#!/usr/bin/env python3
"""移植加速器：把 psych 底座里同名方法的**方法体**搬到官方骨架里。
官网方法名来自官方 exe，底座方法体来自 psych 1.0.4 源码；同名即搬，未命中留 TODO。
用法: python3 07_transplant.py <官方类名,如 gameplay.PlayState> [--base psych1.0.4]
输出: out/impl/<pkg>/<Class>.hx，并在 stdout 打命中率
"""
import os,re,sys,glob
PSY='/home/user/psych-1.0.4/source'
OUR='/home/user/src/src'
def parse_methods(path):
    src=open(path,encoding='utf-8',errors='ignore').read()
    out={}
    for m in re.finditer(r'^[ \t]*(?:override\s+|public\s+|private\s+|static\s+|inline\s+|@:[\w.]+\s*)*function\s+([A-Za-z_$][A-Za-z0-9_$]*)\s*\(',src,re.M):
        name=m.group(1); i=src.find('(',m.start())
        # 找到签名结束的 '{'
        depth=0; j=i
        while j<len(src):
            c=src[j]
            if c=='(': depth+=1
            elif c==')': depth-=1
            elif c=='{' and depth==0: break
            j+=1
        if j>=len(src): continue
        k=j; d=0
        while k<len(src):
            if src[k]=='{': d+=1
            elif src[k]=='}':
                d-=1
                if d==0: break
            k+=1
        out[name]=src[m.start():k+1]
    return out
def find_src(cls):
    for root in (OUR,PSY):
        for p in glob.glob(os.path.join(root,'**',cls+'.hx'),recursive=True): return p
    return None
ALIAS={'PlayStateBase':'PlayState','ChartEditorAPI':'ChartingState','EventEditorState':'ChartingState',
 'ChartEditorState':'ChartingState','EditorGrid':'ChartingState','GridNoteObject':'Note','FunkinLua':'FunkinLua'}
def candidates(cls):
    out=[cls]
    if cls in ALIAS: out.insert(0,ALIAS[cls])
    if cls.endswith('Base'): out.append(cls[:-4])
    if cls.endswith('API'): out.append(cls[:-3])
    return list(dict.fromkeys(out))
def main():
    full=sys.argv[1]; pkg,cls=full.rsplit('.',1)
    order=[]
    for l in open('out/pool_order.tsv',encoding='utf-8'):
        p,c,i,m=l.rstrip('\n').split('\t')
        if '%s.%s'%(p,c)==full: order.append((int(i),m))
    miss=[]
    for l in open('out/coverage.tsv',encoding='utf-8'):
        c,a,b,n,ms=l.rstrip('\n').split('\t')
        if c==full: miss=[x for x in ms.split(',') if x]
    cand=None; pool={}
    for cn in candidates(cls):
        c2=find_src(cn)
        if c2:
            p2=parse_methods(c2)
            if len(p2)>len(pool): cand,pool=c2,p2
    # 多个底座合并（同名方法取先到的）
    for cn in candidates(cls):
        c2=find_src(cn)
        if c2 and c2!=cand:
            for k,v in parse_methods(c2).items(): pool.setdefault(k,v)
    hit=[]; todo=[]
    for m in sorted(set(miss),key=lambda x:dict((mm,i) for i,mm in order).get(x,9999)):
        if m in pool: hit.append(m)
        else: todo.append(m)
    os.makedirs(os.path.join('out/impl',*pkg.split('.')),exist_ok=True)
    p=os.path.join('out/impl',*pkg.split('.'),cls+'.hx')
    L=['package %s;'%pkg,'',
       '// 反编译移植：方法名与顺序来自官方 exe；方法体来自 %s 的同名方法（逐字搬运，未做语义改写）。'%(cand or '（无底座）'),
       '// 命中 %d / %d，未命中 %d（见文件尾 TODO）。'%(len(hit),len(miss),len(todo)),'',
       'class %s {'%cls]
    for m in hit:
        body=pool[m].replace('\n','\n    ')
        L+=['    '+body,'']
    for m in todo:
        L+=['    public function %s():Dynamic {'%m,'        throw new haxe.Exception("TODO %s.%s");'%(cls,m),'    }','']
    L.append('}')
    open(p,'w',encoding='utf-8').write('\n'.join(L)+'\n')
    print('%s: 底座=%s 命中 %d/%d (%.0f%%) 未命中 %d → %s'%(full,os.path.relpath(cand,'/home/user') if cand else '-',len(hit),len(miss),100*len(hit)/max(1,len(miss)),len(todo),p))
if __name__=='__main__': main()
