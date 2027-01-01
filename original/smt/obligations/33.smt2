; map comparator equivalence is exact key equality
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
(declare-const z Key)
(define-fun lt ((x Key) (y Key)) Bool
 (or (< (tag x) (tag y))
 (and (= (tag x) (tag y)) (< (a x) (a y)))
 (and (= (tag x) (tag y)) (= (a x) (a y)) (< (b x) (b y)))))


(assert (not (= (and (not (lt k h)) (not (lt h k))) (= k h))))
(check-sat)
