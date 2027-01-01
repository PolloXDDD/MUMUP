#!/usr/bin/env python3
"""Independent Clang C++17 AST comparison, additional diagnostic outside Lean."""
from frontend import *
import hashlib,subprocess,difflib,os
work=root/'build/syntax';work.mkdir(parents=True,exist_ok=True)
def render():
    src=['import Certificate.Cpp.Render','open MUMUP.Native.Cpp']
    src.extend(f'#eval IO.println (String.intercalate " " (render Source.program true .{k}))' for k in functions)
    script=work/'Explicit.lean'
    script.write_text('\n'.join(src)+'\n')
    lines=subprocess.check_output(['lean',str(script)],cwd=root).splitlines()
    check(len(lines)==len(functions),lines[:2])
    buf=source
    for n,line in reversed(list(zip(functions.values(),lines,strict=True))):
        buf=buf[:n.start_byte]+line+buf[n.end_byte:]
    path=work/'Parenthesized.cpp'
    path.write_bytes(buf)
    return path
def read(path):
    p=subprocess.Popen(['clang++','-std=c++17','-Wno-parentheses-equality','-fsyntax-only','-Xclang','-ast-dump=json',str(path)],stdout=subprocess.PIPE)
    # Each direct child of TranslationUnitDecl begins at 4 spaces.
    live=False; decls=[]; temp=None
    for line in p.stdout:
        if line==b'    {\n':
            temp=[]
        if temp is None: continue
        if b'"file": "'+str(path).encode()+b'"' in line and len(temp)<15:live=True
        if live or len(temp)<32:temp.append(line)
        if line.rstrip() in [b'    },',b'    }']:
            if live:
                node=json.loads(b''.join(temp).rstrip().rstrip(b','))
                decls.append(node)
            temp=None
    check(p.wait()==0,'clang++ failed')
    names=[d.get('name') for d in decls]
    check('Id' in names and 'solve' in names and 'Arena' in names and 'Key' in names,names)
    return decls[names.index('Id'):names.index('solve')+1]

def shape(xs):
    addresses={}
    def clean(x):
        if isinstance(x,list):return list(map(clean,x))
        if isinstance(x,dict):
            if x.get('kind')=='ParenExpr':
                check(len(x['inner'])==1,'invalid parenthesized expression')
                return clean(x['inner'][0])
            return {k:clean(v) for k,v in x.items() if k not in ['loc','range','id']}
        if isinstance(x,str):
            if re.fullmatch('0x[0-9a-f]+',x):return addresses.setdefault(x,'ref'+str(len(addresses)))
            return re.sub(r' at [^()]*\.cpp:\d+:\d+', ' at SOURCE',x)
        return x
    return clean(xs)
def string(x):return json.dumps(x,sort_keys=True,indent=1)
def fingerprint(x):return hashlib.sha256(string(x).encode()).hexdigest()
if __name__=='__main__':
    paren=render()
    c=shape(read(root/'MUMUP_solver.cpp')); e=shape(read(paren))
    print('Clang -std=c++17. Ignore locations, opaque node IDs and ParenExpr.')
    print('Through solve, including type aliases, constructors and implicit conversions.')
    print('Original      ',fingerprint(c));print('Parenthesized ',fingerprint(e))
    if c!=e:
        diff=list(difflib.unified_diff(string(c).splitlines(),string(e).splitlines(),n=2))
        (work/'diff.txt').write_text('\n'.join(diff))
        sys.exit('\n'.join(diff[:60]))
    print('Matched',len(c),'top-level declarations.')
