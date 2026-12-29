#!/usr/bin/env python3
"""修复移植体带来的语法/修饰符问题：override无父类、new带返回类型、super无父类、构造体错配"""
import glob,re,os,shutil
SRC='out/impl8'; DST='out/impl9'
if os.path.isdir(DST): shutil.rmtree(DST)
shutil.copytree(SRC,DST)
stat={'override':0,'new':0,'super':0}
for p in glob.glob(DST+'/**/*.hx',recursive=True):
    t=open(p,encoding='utf-8').read(); orig=t
    has_parent=bool(re.search(r'^\s*(?:class|interface)\s+\w+[^\{]*\bextends\b',t,re.M))
    if not has_parent:
        n=t.count('override function'); t=t.replace('override function','function'); stat['override']+=n
        if 'super.' in t:
            stat['super']+=t.count('super.')
            t=re.sub(r'\bsuper\.', 'this.', t)
    # new 不能有返回类型
    def fixnew(m):
        stat['new']+=1
        return m.group(1)+'public function new('
    t=re.sub(r'(?m)^([ \t]*)public function new\(\):Dynamic \{', lambda m:m.group(1)+'public function new() {', t)
    t=re.sub(r'(?m)^([ \t]*)public function new\((\))?([^)]*)\):Dynamic', lambda m:m.group(1)+'public function new('+m.group(3)+')', t)
    if t!=orig: open(p,'w',encoding='utf-8').write(t)
print(stat)
