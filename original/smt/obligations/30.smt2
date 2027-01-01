; one-based literal to Fin index
(set-option :timeout 5000)
(declare-const x Int)(declare-const n Int)(declare-const i Int)
(define-fun min64 () Int (- 9223372036854775808))
(define-fun max64 () Int 9223372036854775807)
(define-fun maxId () Int 18446744073709551615)
(define-fun absX () Int (ite (< x 0) (- x) x))

(assert (<= 1 i))
(assert (<= i n))
(assert (not (and (<= 0 (- i 1)) (< (- i 1) n))))
(check-sat)
