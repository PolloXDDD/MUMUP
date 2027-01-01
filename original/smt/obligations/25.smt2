; rewrite phase 2 decreases work
(set-option :timeout 5000)
(declare-const L Int)(declare-const R Int)(declare-const rest Int)
(declare-const parent Int)

(assert (<= 0 rest))
(assert (not (= (+ rest 1) (+ 1 rest))))
(check-sat)
