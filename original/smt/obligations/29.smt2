; variable loop increment cannot wrap on 64-bit size_t
(set-option :timeout 5000)
(declare-const x Int)(declare-const n Int)(declare-const i Int)
(define-fun min64 () Int (- 9223372036854775808))
(define-fun max64 () Int 9223372036854775807)
(define-fun maxId () Int 18446744073709551615)
(define-fun absX () Int (ite (< x 0) (- x) x))

(assert (<= 0 n))
(assert (<= n max64))
(assert (<= 1 i))
(assert (<= i n))
(assert (not (and (> (+ i 1) i) (<= (+ i 1) maxId))))
(check-sat)
