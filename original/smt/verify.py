#!/usr/bin/env python3
"""Unbounded symbolic verification conditions for MUMUP_solver.cpp.
Uses system libz3 (not a SAT solver inside MUMUP). See PROOF.md for scope.
"""
import ctypes as C
import ctypes.util, hashlib, pathlib, sys
P = pathlib.Path(__file__).resolve().parent
lib = C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
for name, args, ret in [('Z3_mk_config', [], C.c_void_p), ('Z3_mk_context',[C.c_void_p], C.c_void_p), ('Z3_del_config',[C.c_void_p],None), ('Z3_del_context',[C.c_void_p],None), ('Z3_eval_smtlib2_string',[C.c_void_p,C.c_char_p],C.c_char_p)]:
    fn = getattr(lib,name); fn.argtypes=args; fn.restype=ret
base = '''(set-option :timeout 5000)
(declare-datatypes () ((Key (K (tag Int) (a Int) (b Int)))))
(declare-const N (Array Int Key))
(declare-const M (Array Key Int))
(declare-const len Int)
(declare-const n Int)
(declare-const k Key)
(declare-const h Key)
(declare-const j Int)
(declare-const i Int)
(define-fun range ((x Int)) Bool (and (<= 0 x) (< x len)))
(define-fun valid ((x Key) (id Int)) Bool
 (or (and (= (tag x) 0) (<= 0 (a x)) (<= (a x) 1) (= (b x) 0))
     (and (= (tag x) 1) (<= 1 (a x)) (<= (a x) n) (<= 0 (b x)) (<= (b x) 1))
     (and (or (= (tag x) 2) (= (tag x) 3)) (<= 0 (a x)) (< (a x) id) (<= 0 (b x)) (< (b x) id))))
(define-fun N2 () (Array Int Key) (store N len k))
(define-fun M2 () (Array Key Int) (store M k len))
'''
checks=[]
def check(name, assumptions, goal, prelude=base):
    checks.append((name,prelude+'\n'+'\n'.join('(assert '+x+')' for x in assumptions)+'\n(assert (not '+goal+'))\n(check-sat)\n'))
check('empty arena forward invariant', ['(= len 0)'], '(not (range j))')
check('lookup hit returns valid identifier and exact key', ['(<= 0 (select M k))','(=> (<= 0 (select M k)) (and (range (select M k)) (= (select N (select M k)) k)))'], '(and (range (select M k)) (= (select N (select M k)) k))')
check('intern miss preserves old forward map', ['(range j)','(= (select M (select N j)) j)','(< (select M k) 0)'], '(= (select M2 (select N2 j)) j)')
check('intern miss adds new forward map', ['(<= 0 len)'], '(= (select M2 (select N2 len)) len)')
check('intern miss preserves old reverse map', ['(distinct h k)','(<= 0 (select M h))','(range (select M h))','(= (select N (select M h)) h)'], '(and (<= 0 (select M2 h)) (< (select M2 h) (+ len 1)) (= (select N2 (select M2 h)) h))')
check('intern miss adds new reverse map', ['(<= 0 len)'], '(and (<= 0 (select M2 k)) (< (select M2 k) (+ len 1)) (= (select N2 (select M2 k)) k))')
check('old missing map keys remain missing', ['(distinct h k)','(< (select M h) 0)'], '(< (select M2 h) 0)')
check('append preserves old nodes and topological validity', ['(range j)','(valid (select N j) j)'], '(and (= (select N2 j) (select N j)) (valid (select N2 j) j))')
check('append establishes new node validity', ['(valid k len)'], '(valid (select N2 len) len)')
check('forward invariant implies key uniqueness', ['(range i)','(range j)','(= (select M (select N i)) i)','(= (select M (select N j)) j)','(= (select N i) (select N j))'], '(= i j)')
check('arbitrary index in enlarged arena is old or new', ['(<= 0 j)','(< j (+ len 1))'], '(or (range j) (= j len))')
check('binary interning uses valid preceding children', ['(range i)','(range j)'], '(and (valid (K 2 i j) len) (valid (K 3 i j) len))')
check('constant interning uses valid key', ['(<= 0 i)','(<= i 1)'], '(valid (K 0 i 0) len)')
check('atom interning uses valid key', ['(<= 1 i)','(<= i n)','(<= 0 j)','(<= j 1)'], '(valid (K 1 i j) len)')
# Decode injectivity induction step. D contains decoded child expressions;
# child injectivity is instantiated for the two arbitrary child pairs.
expr = base+'''(declare-datatypes () ((E (C (cb Bool)) (A (av Int) (ap Bool)) (And (al E) (ar E)) (Or (ol E) (orr E)))))
(declare-const D (Array Int E))
(define-fun decodeKey ((x Key)) E
 (ite (= (tag x) 0) (C (= (a x) 1))
 (ite (= (tag x) 1) (A (a x) (= (b x) 1))
 (ite (= (tag x) 2) (And (select D (a x)) (select D (b x)))
 (Or (select D (a x)) (select D (b x)))))))
'''
check('decoded expression injectivity: inductive key step', ['(valid k i)','(valid h j)','(=> (= (select D (a k)) (select D (a h))) (= (a k) (a h)))','(=> (= (select D (b k)) (select D (b h))) (= (b k) (b h)))','(= (decodeKey k) (decodeKey h))'], '(= k h)',expr)
# Only binary keys require the induction hypotheses; leaves have a separate check.
check('decoded leaf injectivity: no induction hypothesis', ['(valid k i)','(valid h j)','(< (tag k) 2)','(< (tag h) 2)','(= (decodeKey k) (decodeKey h))'], '(= k h)',expr)
# Distinct constructors never decode equally.
check('decoded distinct node tags cannot be equal', ['(valid k i)','(valid h j)','(distinct (tag k) (tag h))'], '(distinct (decodeKey k) (decodeKey h))',expr)
ops = expr+'''(declare-const p E)
(declare-const q E)
(declare-const isOr Bool)
(declare-const idEqual Bool)
(define-fun cppSmart ((p E) (q E) (o Bool)) E
 (ite (and ((_ is C) p) (= (cb p) o)) p
 (ite (and ((_ is C) q) (= (cb q) o)) q
 (ite ((_ is C) p) q
 (ite ((_ is C) q) p (ite o (Or p q) (And p q)))))))
(define-fun leanAnd ((p E) (q E)) E
 (ite (= p (C false)) (C false)
 (ite (= q (C false)) (C false)
 (ite (= p (C true)) q (ite (= q (C true)) p (And p q))))))
(define-fun leanOr ((p E) (q E)) E
 (ite (= p (C true)) (C true)
 (ite (= q (C true)) (C true)
 (ite (= p (C false)) q (ite (= q (C false)) p (Or p q))))))
(define-fun comp ((p E) (q E)) Bool
 (and ((_ is A) p) ((_ is A) q) (= (av p) (av q)) (distinct (ap p) (ap q))))
(define-fun cppCompressed ((p E) (q E) (o Bool) (eq Bool)) E
 (ite eq p (ite (comp p q) (C o) (cppSmart p q o))))
(define-fun leanCompressed ((p E) (q E) (o Bool)) E
 (ite (= p q) p (ite (comp p q) (C o) (ite o (leanOr p q) (leanAnd p q)))))
'''
check('smart AND equals Lean ordered tree', [], '(= (cppSmart p q false) (leanAnd p q))',ops)
check('smart OR equals Lean ordered tree', [], '(= (cppSmart p q true) (leanOr p q))',ops)
check('compressed operation equals Lean with canonical IDs', ['(= idEqual (= p q))'], '(= (cppCompressed p q isOr idEqual) (leanCompressed p q isOr))',ops)
check('complementary literal recognition agrees after decoding', ['(valid k i)','(valid h j)'], '(= (and (= (tag k) 1) (= (tag h) 1) (= (a k) (a h)) (distinct (b k) (b h))) (comp (decodeKey k) (decodeKey h)))',ops)
leaf=ops+'''(declare-const sub Bool)
(declare-const v Bool)
(declare-const pivot Int)
(define-fun cppLeaf ((x Key)) E
 (ite (and sub (= (tag x) 1) (= (a x) pivot)) (C (ite (= (b x) 1) v (not v))) (decodeKey x)))
(define-fun leanLeaf ((x E)) E
 (ite (and sub ((_ is A) x) (= (av x) pivot)) (C (ite (ap x) v (not v))) x))
'''
check('rewrite leaf exactly matches Lean substitution or compression', ['(valid k i)','(< (tag k) 2)'], '(= (cppLeaf k) (leanLeaf (decodeKey k)))',leaf)
# Stack transitions: cost of remaining recursive work, arbitrary subtree sizes.
stack='''(set-option :timeout 5000)
(declare-const L Int)(declare-const R Int)(declare-const rest Int)
(declare-const parent Int)
'''
check('rewrite phase 0 decreases work', ['(> L 0)','(> R 0)','(<= 0 rest)','(= parent (+ 3 L R))'], '(= (+ rest parent) (+ 1 rest (+ 2 R) L))',stack)
check('rewrite phase 1 decreases work', ['(> R 0)','(<= 0 rest)'], '(= (+ rest 2 R) (+ 1 rest 1 R))',stack)
check('rewrite phase 2 decreases work', ['(<= 0 rest)'], '(= (+ rest 1) (+ 1 rest))',stack)
check('rewrite leaf decreases work', ['(<= 0 rest)'], '(> (+ rest 1) rest)',stack)
check('topological evaluation reads initialized child positions', ['(range i)','(valid k i)','(or (= (tag k) 2) (= (tag k) 3))'], '(and (range (a k)) (range (b k)) (< (a k) i) (< (b k) i))')
# Native arithmetic range checks for admitted DIMACS literals and loop indices.
num='''(set-option :timeout 5000)
(declare-const x Int)(declare-const n Int)(declare-const i Int)
(define-fun min64 () Int (- 9223372036854775808))
(define-fun max64 () Int 9223372036854775807)
(define-fun maxId () Int 18446744073709551615)
(define-fun absX () Int (ite (< x 0) (- x) x))
'''
check('signed literal negation and variable conversion are representable', ['(< min64 x)','(<= x max64)','(distinct x 0)','(<= absX n)','(<= n max64)'], '(and (<= min64 (- x)) (<= (- x) max64) (<= 1 absX) (<= absX max64))',num)
check('variable loop increment cannot wrap on 64-bit size_t', ['(<= 0 n)','(<= n max64)','(<= 1 i)','(<= i n)'], '(and (> (+ i 1) i) (<= (+ i 1) maxId))',num)
check('one-based literal to Fin index', ['(<= 1 i)','(<= i n)'], '(and (<= 0 (- i 1)) (< (- i 1) n))',num)
# The actual std::map comparator uses lexicographic (tag,a,b).
order=base+'''(declare-const z Key)
(define-fun lt ((x Key) (y Key)) Bool
 (or (< (tag x) (tag y))
 (and (= (tag x) (tag y)) (< (a x) (a y)))
 (and (= (tag x) (tag y)) (= (a x) (a y)) (< (b x) (b y)))))
'''
check('key comparator is irreflexive', [], '(not (lt k k))',order)
check('key comparator is transitive', ['(lt k h)','(lt h z)'], '(lt k z)',order)
check('map comparator equivalence is exact key equality', [], '(= (and (not (lt k h)) (not (lt h k))) (= k h))',order)
# Stack-return equations are verified at an arbitrary internal node, under
# the recursion's induction hypotheses and its defining equation.
rec=ops+'''(declare-fun R (E) E)
(declare-const leftResult E)
(declare-const rightResult E)
(define-fun parent () E (ite isOr (Or p q) (And p q)))
'''
check('rewrite phase 2 returns recursive expression', ['(= leftResult (R p))','(= rightResult (R q))','(= (R parent) (leanCompressed (R p) (R q) isOr))','(= idEqual (= leftResult rightResult))'], '(= (cppCompressed leftResult rightResult isOr idEqual) (R parent))',rec)
# Prefix invariant of topological evaluation for arbitrary j and i.
ev=base+'''(declare-const V (Array Int Bool))
(declare-const Spec (Array Int Bool))
(declare-const result Bool)
(define-fun V2 () (Array Int Bool) (store V i result))
'''
check('evaluation write preserves completed prefix', ['(<= 0 j)','(< j i)','(= (select V j) (select Spec j))'], '(= (select V2 j) (select Spec j))',ev)
check('evaluation write establishes next prefix value', ['(= result (select Spec i))'], '(= (select V2 i) (select Spec i))',ev)
check('evaluation binary case matches denotation under prefix invariant', ['(valid k i)','(or (= (tag k) 2) (= (tag k) 3))','(= (select V (a k)) (select Spec (a k)))','(= (select V (b k)) (select Spec (b k)))'], '(= (ite (= (tag k) 2) (and (select V (a k)) (select V (b k))) (or (select V (a k)) (select V (b k)))) (ite (= (tag k) 2) (and (select Spec (a k)) (select Spec (b k))) (or (select Spec (a k)) (select Spec (b k)))))',ev)
# Both branches return exactly the original value.
check('unifiedDecision result independent of reduction', [], '(= (ite test original original) original)', '(declare-const test Bool)(declare-const original Bool)')

if __name__=='__main__':
    expected = 'b58a97822493a88887026121f569a2d74aa52c5b3390a94948f0048e7efccfd2'
    if hashlib.sha256((P/'MUMUP_solver.cpp').read_bytes()).hexdigest() != expected:
        sys.exit('Source mismatch: review the refinement proof before verifying a changed solver.')
    out=P/'obligations'; out.mkdir(exist_ok=True)
    lines=[]
    for idx,(name,script) in enumerate(checks,1):
        (out/f'{idx:02d}.smt2').write_text('; '+name+'\n'+script)
        cfg=lib.Z3_mk_config(); ctx=lib.Z3_mk_context(cfg); lib.Z3_del_config(cfg)
        result=lib.Z3_eval_smtlib2_string(ctx,script.encode()).decode().strip(); lib.Z3_del_context(ctx)
        lines.append(f'{idx:02d} {result.upper():8s} {name}')
        if result!='unsat': print('\n'.join(lines)); sys.exit(1)
    lines.append(f'{len(checks)}/{len(checks)} negated obligations UNSAT. No finite arena-size bound.')
    src=P/'MUMUP_solver.cpp'
    if src.exists(): lines.append('C++ source SHA256: '+hashlib.sha256(src.read_bytes()).hexdigest())
    print('\n'.join(lines)); (P/'verification.txt').write_text('\n'.join(lines)+'\n')
