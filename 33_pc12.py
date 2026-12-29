#!/usr/bin/env python3
import glob,os,re,subprocess,concurrent.futures as cf
H='/tmp/haxe_20240807093059_760c0dd/haxe'
os.environ['HAXE_STD_PATH']='/tmp/haxe_20240807093059_760c0dd/std'
files=[p for p in glob.glob('out/impl8/**/*.hx',recursive=True)]
def name(f):
    rel=os.path.relpath(f,'out/impl12')[:-3]
    parts=rel.split('/')
    return '.'.join(parts)
def chk(f):
    q=name(f)
    r=subprocess.run([H,'--no-output','-cp','out/impl12','-main',q],capture_output=True,text=True,timeout=120)
    out=(r.stdout+r.stderr).strip()
    return f,out
bad=[]; ok=0
with cf.ThreadPoolExecutor(max_workers=12) as ex:
    for f,out in ex.map(chk,files):
        first=out.split('\n')[0] if out else ''
        if 'Unexpected' in out or 'syntax' in out.lower() or 'Missing' in out or 'expected' in out:
            bad.append((f,first))
        else: ok+=1
print('解析通过(仅类型错误或无错) %d / %d'%(ok,len(files)))
print('解析失败 %d'%len(bad))
for f,e in bad[:15]: print(' ',f,'|',e[:110])
open('out/parse_fail.tsv','w').write('\n'.join('%s\t%s'%(f,e) for f,e in bad))
