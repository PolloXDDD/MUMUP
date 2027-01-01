#!/usr/bin/env python3
"""Source-derived, path-complete SMT checks of four scalar routines.
Not a whole-program verifier. Fail closed on unknown IR instructions.
Requires clang++ 17, llvmlite and libz3. See README.md.
"""
import ctypes as C, ctypes.util, hashlib, pathlib, re, subprocess
from llvmlite import binding as llvm
P=pathlib.Path(__file__).resolve().parent
subprocess.run(['clang++','-std=c++17','-O2','-fno-access-control','-S','-emit-llvm','native_obligations.cpp','-o','native.ll'],cwd=P,check=True)
mod=llvm.parse_assembly((P/'native.ll').read_text()); mod.verify()
assert 'x86_64' in mod.triple
lib=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
for name,args,ret in [('Z3_mk_config',[],C.c_void_p),('Z3_mk_context',[C.c_void_p],C.c_void_p),('Z3_del_config',[C.c_void_p],None),('Z3_del_context',[C.c_void_p],None),('Z3_eval_smtlib2_string',[C.c_void_p,C.c_char_p],C.c_char_p)]:
 f=getattr(lib,name);f.argtypes=args;f.restype=ret

def bv(v,w):return f'(_ bv{v%(1<<w)} {w})'
def w(v):return int(str(v.type)[1:])
def eq(a,b):return f'(= {a} {b})'
def neg(a):return f'(not {a})'
def conj(a):return '(and '+ ' '.join(a)+')' if a else 'true'
def term(op,*args):return '('+op+' '+' '.join(args)+')'
def truth(a):return eq(a,'#b1')
def bit(a):return term('ite',a,'#b1','#b0')
def generate(name, names):
 f=mod.get_function(name); args=list(f.arguments); blocks={hash(b):b for b in f.blocks}; env={}; decl=[]
 for a,s in zip(args,names):
  env[hash(a)]=s
  if str(a.type)!='ptr':decl.append(f'(declare-const {s} (_ BitVec {w(a)}))')
  else:assert name=='native_valid' and s=='arena'
 if name=='native_valid':decl.append('(declare-const n (_ BitVec 64))')
 out=[]
 def walk(b,previous,e,guards,seen):
  if b in seen:raise ValueError('unexpected cycle')
  e=e.copy(); seen=seen|{b}
  def val(v):
   if v.is_constant:
    assert str(v.type).startswith('i');return bv(v.get_constant_value(),w(v))
   return e[hash(v)]
  for i in blocks[b].instructions:
   o=list(i.operands); op=i.opcode
   if op=='icmp':
    pred=re.search(r'icmp (\w+)',str(i))[1]; a,c=map(val,o)
    rel={'eq':'=','ne':'distinct','ult':'bvult','ule':'bvule','ugt':'bvugt','uge':'bvuge','slt':'bvslt','sle':'bvsle','sgt':'bvsgt','sge':'bvsge'}[pred]
    r=bit(term(rel,a,c))
   elif op in ('and','or','xor','add','sub'):r=term('bv'+op,*map(val,o))
   elif op=='phi':
    ix=[hash(x) for x in i.incoming_blocks].index(previous);r=val(o[ix])
   elif op=='freeze':r=val(o[0]) # input is initialized, non-poison by precondition
   elif op=='getelementptr':
    assert name=='native_valid' and val(o[0])=='arena' and o[1].get_constant_value()==80
    r='n_address' # contract: pointer to live Arena and field n at ABI offset 80
   elif op=='load':
    assert name=='native_valid' and val(o[0])=='n_address' and w(i)==64;r='n'
   elif op=='call':
    assert o[-1].name=='llvm.abs.i64' and len(o)==3 and o[1].get_constant_value()==1
    x=val(o[0]);r=term('ite',term('bvslt',x,bv(0,64)),term('bvneg',x),x)
    guards=guards+[neg(eq(x,bv(1<<63,64)))] # LLVM abs poison at INT64_MIN
   elif op=='br':
    if len(o)==1:walk(hash(o[0]),b,e,guards,seen)
    else:
     # LLVM operand order: condition, false target, true target
     c=truth(val(o[0]));walk(hash(o[2]),b,e,guards+[c],seen);walk(hash(o[1]),b,e,guards+[neg(c)],seen)
    return
   elif op=='switch':
    tests=[]
    for j in range(2,len(o),2):
     c=eq(val(o[0]),val(o[j]));tests.append(c);walk(hash(o[j+1]),b,e,guards+[c],seen)
    walk(hash(o[1]),b,e,guards+[neg(c) for c in tests],seen);return
   elif op=='ret':out.append((conj(guards),val(o[0])));return
   else:raise ValueError(f'unsupported instruction {i}')
   e[hash(i)]=r
  raise ValueError('unterminated block')
 walk(next(iter(blocks)),None,env,[],set());return '\n'.join(decl),out

cases=[
 ('native_var',['x'],neg(eq('x',bv(1<<63,64))),term('ite',term('bvslt','x',bv(0,64)),term('bvneg','x'),'x')),
 ('native_eq',['t','a','b','u','c','d'],'true',bit(conj([eq('t','u'),eq('a','c'),eq('b','d')]))),
 ('native_lt',['t','a','b','u','c','d'],'true',bit(term('or',term('bvult','t','u'),conj([eq('t','u'),term('bvult','a','c')]),conj([eq('t','u'),eq('a','c'),term('bvult','b','d')])))),
 ('native_valid',['arena','t','a','b','id'],'true',bit(term('or',conj([eq('t',bv(0,32)),term('bvule','a',bv(1,64)),eq('b',bv(0,64))]),conj([eq('t',bv(1,32)),term('bvuge','a',bv(1,64)),term('bvule','a','n'),term('bvule','b',bv(1,64))]),conj([term('or',eq('t',bv(2,32)),eq('t',bv(3,32))),term('bvult','a','id'),term('bvult','b','id')]))))]
(P/'smt').mkdir(exist_ok=True)
count=0
for name,names,pre,spec in cases:
 decl,paths=generate(name,names)
 # Prove total path coverage under precondition, then each return equals spec.
 goals=[('coverage',neg(term('or',*(g for g,r in paths))))]+[(f'path{j}',conj([g,neg(eq(r,spec))])) for j,(g,r) in enumerate(paths)]
 for suffix,counterexample in goals:
  smt=f'(set-logic QF_BV)\n{decl}\n(assert {pre})\n(assert {counterexample})\n(check-sat)\n'
  (P/'smt'/f'{name}_{suffix}.smt2').write_text(smt)
  cfg=lib.Z3_mk_config();ctx=lib.Z3_mk_context(cfg);lib.Z3_del_config(cfg)
  try:result=lib.Z3_eval_smtlib2_string(ctx,smt.encode()).decode().strip()
  finally:lib.Z3_del_context(ctx)
  print(name,suffix,result);assert result=='unsat';count+=1
print(f'{count}/{count} source-derived bit-vector obligations passed')
print('source SHA256:',hashlib.sha256((P/'MUMUP_solver.cpp').read_bytes()).hexdigest())
print('IR SHA256:',hashlib.sha256((P/'native.ll').read_bytes()).hexdigest())
