; rewrite leaf exactly matches Lean substitution or compression
(set-option :timeout 5000)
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
(declare-datatypes () ((E (C (cb Bool)) (A (av Int) (ap Bool)) (And (al E) (ar E)) (Or (ol E) (orr E)))))
(declare-const D (Array Int E))
(define-fun decodeKey ((x Key)) E
 (ite (= (tag x) 0) (C (= (a x) 1))
 (ite (= (tag x) 1) (A (a x) (= (b x) 1))
 (ite (= (tag x) 2) (And (select D (a x)) (select D (b x)))
 (Or (select D (a x)) (select D (b x)))))))
(declare-const p E)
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
(declare-const sub Bool)
(declare-const v Bool)
(declare-const pivot Int)
(define-fun cppLeaf ((x Key)) E
 (ite (and sub (= (tag x) 1) (= (a x) pivot)) (C (ite (= (b x) 1) v (not v))) (decodeKey x)))
(define-fun leanLeaf ((x E)) E
 (ite (and sub ((_ is A) x) (= (av x) pivot)) (C (ite (ap x) v (not v))) x))

(assert (valid k i))
(assert (< (tag k) 2))
(assert (not (= (cppLeaf k) (leanLeaf (decodeKey k)))))
(check-sat)
