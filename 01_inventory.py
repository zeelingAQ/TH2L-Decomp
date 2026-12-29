#!/usr/bin/env python3
"""从官方 FreakEngine.exe 的可读字符串里恢复 Haxe 全限定名清单。

官方二进制不入库，只入库本脚本与派生出的文本清单。
输出：
  out/classes.tsv   pkg<TAB>Class<TAB>method_count<TAB>methods(逗号)
  out/methods.tsv   pkg.Class<TAB>member
  out/summary.txt   各包统计
"""
import re,sys,collections,os
EXE=os.environ.get('EXE','/home/user/official_exe/FreakEngine.exe')
NAME=re.compile(r'^(?:[a-z][a-z0-9_]*\.)+[A-Z][A-Za-z0-9_]*(?:\.[A-Za-z_$][A-Za-z0-9_$]*)?$')
def strings(path,lo=6,hi=200):
    d=open(path,'rb').read()
    for chunk in d.split(b'\x00'):
        if lo<=len(chunk)<=hi:
            try: yield chunk.decode('ascii')
            except UnicodeDecodeError: pass
def main():
    os.makedirs('out',exist_ok=True)
    seen=set(); cls=collections.OrderedDict()
    for s in strings(EXE):
        if not NAME.match(s): continue
        seen.add(s)
        parts=s.split('.')
        if len(parts)>=3 and parts[-1][0].islower() or (len(parts)>=3 and parts[-1][0] in '_$'):
            c='.'.join(parts[:-1]); m=parts[-1]
        else:
            c=s; m=''
        cls.setdefault(c,set())
        if m: cls[c].add(m)
    with open('out/classes.tsv','w',encoding='utf-8') as f:
        for c in sorted(cls):
            ms=sorted(cls[c]); f.write('%s\t%d\t%s\n'%(':'.join([c.split('.')[0]]),0,'')) if False else None
        f.seek(0); f.truncate()
        for c in sorted(cls):
            pkg='.'.join(c.split('.')[:-1]); name=c.split('.')[-1]
            ms=sorted(cls[c])
            f.write('%s\t%s\t%d\t%s\n'%(pkg,name,len(ms),','.join(ms)))
    with open('out/methods.tsv','w',encoding='utf-8') as f:
        for c in sorted(cls):
            for m in sorted(cls[c]): f.write('%s\t%s\n'%(c,m))
    pk=collections.Counter('.'.join(c.split('.')[:-1]).split('.')[0] for c in cls)
    with open('out/summary.txt','w',encoding='utf-8') as f:
        f.write('类 %d，方法名 %d\n\n'%(len(cls),sum(len(v) for v in cls.values())))
        for k,v in pk.most_common():
            f.write('%-28s %5d 类  %6d 方法\n'%(k,v,sum(len(cls[c]) for c in cls if c.split('.')[0]==k)))
    print('唯一全限定串',len(seen))
    print('类',len(cls),'方法名',sum(len(v) for v in cls.values()))
if __name__=='__main__': main()
