#!/usr/bin/env python3
"""Cross-check the typed program against tokens from the preprocessed C++ source."""
from frontend import *
import subprocess
def clang_tokens():
    proc=subprocess.Popen(['clang++','-std=c++17','-fsyntax-only','-Xclang','-dump-tokens','MUMUP_solver.cpp'],
        cwd=root,stderr=subprocess.PIPE,stdout=subprocess.DEVNULL)
    hits=[]
    lines=source.splitlines()
    for line in proc.stderr:
        if b'Loc=<MUMUP_solver.cpp:' not in line:continue
        m=re.fullmatch(rb"(\S+) '(.*)'\t.*Loc=<MUMUP_solver.cpp:(\d+):(\d+)>\s*",line)
        check(m,line)
        if m[1]==b'eof':break
        t=m[2];row,col=int(m[3]),int(m[4])
        check(lines[row-1][col-1:].startswith(t),(t,row,col))
        hits.append((row,t.decode()))
    check(proc.wait()==0,'Clang failed')
    return hits

def tokens():
    hits=clang_tokens()
    out=['-- Generated from the C++17 token stream using scripts/tokens.py.',
         'import Certificate.Cpp.Render','namespace MUMUP.Native.Cpp.Source',
         'set_option maxRecDepth 32000','set_option maxHeartbeats 8000000','',
         'def supplied : Fn → Tokens']
    total=0; proof=[];report=[]
    for f,n in functions.items():
        a,b=n.start_point.row+1,n.end_point.row+1
        ts=[t for row,t in hits if a<=row<=b]
        check(ts and ts[-1]=='}',f)
        total+=len(ts)
        print(f'{f:18} L{a:3}-{b:3} {len(ts):3} tokens')
        out.append(f'  | .{f} => '+json.dumps(ts))
        proof.append(f'theorem tokens_{f} : render program false .{f} = supplied .{f} := by rfl')
        report.append(f'  | .{f} => tokens_{f}')
    print('functions',len(proof),'tokens',total)
    out+=['']+proof+['','theorem source_tokens : ∀ f, render program false f = supplied f']+report+[
        '','#print axioms source_tokens','end MUMUP.Native.Cpp.Source','']
    return '\n'.join(out)
if __name__=='__main__':write('Certificate/Cpp/Tokens.lean',tokens())
