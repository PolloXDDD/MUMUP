#!/usr/bin/env python3
"""Replay the submitted VC generator on both LLVM modules, checking ABI and syntax."""
from pathlib import Path
import hashlib, subprocess, sys, shutil, re
ROOT=Path(__file__).resolve().parents[1]
src=ROOT/'original/ir'
dst=ROOT/'build/ir'
dst.mkdir(parents=True,exist_ok=True)
for name in ['native_obligations.cpp','MUMUP_solver.cpp']:
    shutil.copyfile((src if name!='MUMUP_solver.cpp' else ROOT)/name, dst/name)
orig=(src/'verify_native_ir.py').read_text()
def change(s,a,b):
    if s.count(a)!=1: raise RuntimeError('unexpected verifier revision: '+a)
    return s.replace(a,b)
if not __debug__: sys.exit('Do not disable assertions in this verifier.')
common=change(orig,"assert name=='native_valid' and val(o[0])=='arena' and o[1].get_constant_value()==80","""assert name=='native_valid' and val(o[0])=='arena'
    if len(o)==2:
     assert 'getelementptr inbounds i8,' in str(i) and o[1].get_constant_value()==80
    else:
     assert len(o)==3 and 'getelementptr inbounds %class.Arena,' in str(i)
     assert [v.get_constant_value() for v in o[1:]]==[0,3]
     layout=llvm.create_target_data(mod.data_layout)
     target=mod.get_struct_type('class.Arena')
     assert layout.get_element_offset(target,3)==80 and str(list(target.elements)[3])=='i64'""")
common=change(common,"elif op in ('and','or','xor','add','sub'):r=term('bv'+op,*map(val,o))","""elif op in ('and','or','xor','add','sub'):
    assert not re.search(r'\\b(?:nsw|nuw|disjoint|exact)\\b',str(i))
    r=term('bv'+op,*map(val,o))""")
common=change(common,'assert \'x86_64\' in mod.triple',"""assert 'x86_64' in mod.triple
assert __debug__ and len([f for f in mod.functions if f.name.startswith('native_')])==4""")
common=change(common,'f=mod.get_function(name); args=list(f.arguments);','f=mod.get_function(name); args=list(f.arguments); assert len(args)==len(names);')
common=change(common,'print(f\'{count}/{count}',"assert count>=15\nprint(f'{count}/{count}")
for archival in [True,False]:
    d=dst/('archive' if archival else 'rebuild')
    d.mkdir(exist_ok=True)
    (d/'smt').mkdir(exist_ok=True)
    print('Archive' if archival else 'Recompiled',flush=True)
    for name in ['native_obligations.cpp','MUMUP_solver.cpp']: shutil.copyfile(dst/name,d/name)
    script=common
    if archival:
        shutil.copyfile(src/'native.ll',d/'native.ll')
        script=change(script,next(x for x in orig.splitlines() if x.startswith('subprocess.run(')), '# load original module')
    else:
        script=change(script,"mod=llvm.parse_assembly((P/'native.ll').read_text()); mod.verify()", """subprocess.run(['llvm-as','native.ll','-o','native.bc'],cwd=P,check=True)
subprocess.run(['opt','-passes=verify','-disable-output','native.bc'],cwd=P,check=True)
mod=llvm.parse_bitcode((P/'native.bc').read_bytes()); mod.verify()""")
    (d/'run.py').write_text(script)
    subprocess.run([sys.executable,'run.py'],cwd=d,check=True)
    def hashes(p):
        return {f.name: hashlib.sha256(f.read_bytes()).hexdigest() for f in p.glob('*.smt2')}
    same=hashes(d/'smt')==hashes(src/'smt')
    print('Identical to supplied SMT queries:',same,flush=True)
    if archival and not same: sys.exit('archival mismatch')
