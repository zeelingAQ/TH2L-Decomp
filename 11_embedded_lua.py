#!/usr/bin/env python3
"""把官方 exe 里内嵌的 Lua 脚本整段切出来（按 NUL 分隔，脚本以 \0 结尾）。"""
import os
EXE=os.environ.get('EXE','/home/user/official_exe/FreakEngine.exe')
d=open(EXE,'rb').read()
os.makedirs('out/lua',exist_ok=True)
idx=0; total=0; rows=[]; pos=0
for chunk in d.split(b'\x00'):
    off=pos; pos+=len(chunk)+1
    if len(chunk)<300: continue
    ratio=sum(1 for b in chunk if b<0x7f)/len(chunk)
    if ratio<0.85: continue
    if b'function ' not in chunk or b'\n' not in chunk: continue
    if chunk.count(b'function ')+chunk.count(b'end')<8: continue
    txt=chunk.decode('utf-8',errors='replace').replace('\r\n','\n')
    idx+=1; total+=len(chunk)
    p='out/lua/%03d_%08x.lua'%(idx,off)
    open(p,'w',encoding='utf-8').write(txt)
    feats=[k for k in ('onCreate','onEvent','goodNoteHit','makeLuaSprite','setProperty','PlayState','Tween','onStepHit','onUpdate') if k in txt]
    rows.append((idx,off,len(chunk),txt.count('function '),','.join(feats),p))
with open('out/lua_index.tsv','w',encoding='utf-8') as f:
    f.write('idx\toffset\tbytes\tfunctions\tfeatures\tpath\n')
    for r in rows: f.write('%d\t0x%x\t%d\t%d\t%s\t%s\n'%r)
print('切出 Lua 脚本 %d 个，合计 %d 字节'%(idx,total))
for r in sorted(rows,key=lambda x:-x[2])[:10]:
    print('  #%d off=0x%x %6d B  函数×%d  %s'%(r[0],r[1],r[2],r[3],r[4]))
