#!/usr/bin/env python3
"""从模组自带的 0.5 Lua 脚本里收集对 Haxe 端的调用证据。
模组逻辑大量写在 Lua 里，Lua 里 :method(...) / setProperty('x') / getProperty('x') /
PlayState.instance.xxx / state.xxx 直接暴露官方 Haxe 侧的方法名与属性名，
可以给缺失方法提供“被谁调用、传什么参数、期望什么返回”的证据链。
输出 out/lua_evidence.tsv: 方法名<TAB>出现次数<TAB>涉及的脚本(前3个)
"""
import os,re,collections,glob
LUA='/home/user/src/0.5-lua'
pat=re.compile(r'[:.]\s*([A-Za-z_][A-Za-z0-9_]{2,})\s*\(')
prop=re.compile(r'(?:set|get)Property\s*\(\s*[\'"]([A-Za-z_][A-Za-z0-9_]*)[\'"]')
cnt=collections.Counter(); where=collections.defaultdict(list)
files=sorted(glob.glob(os.path.join(LUA,'**','*.lua'),recursive=True))
for f in files:
    try: s=open(f,encoding='utf-8',errors='ignore').read()
    except Exception: continue
    for m in pat.finditer(s):
        n=m.group(1)
        if n in ('format','insert','remove','concat','find','gsub','sub','len','sort','sin','cos','abs','floor','random'): continue
        cnt[n]+=1
        if len(where[n])<3 and os.path.basename(f) not in where[n]: where[n].append(os.path.basename(f))
    for m in prop.finditer(s):
        n=m.group(1); cnt[n]+=1
        if len(where[n])<3 and os.path.basename(f) not in where[n]: where[n].append(os.path.basename(f))
miss=set()
for l in open('out/coverage.tsv',encoding='utf-8'):
    c,a,b,n,ms=l.rstrip('\n').split('\t')
    for x in ms.split(','):
        if x: miss.add(x)
hit=sorted(((k,v) for k,v in cnt.items() if k in miss), key=lambda x:-x[1])
with open('out/lua_evidence.tsv','w',encoding='utf-8') as f:
    for k,v in hit: f.write('%s\t%d\t%s\n'%(k,v,' '.join(where[k])))
print('Lua 脚本 %d 个，收集到调用名 %d 个'%(len(files),len(cnt)))
print('其中命中缺失方法名 %d / %d'%(len(hit),len(miss)))
for k,v in hit[:12]: print('  %-28s %4d  %s'%(k,v,where[k][:2]))
