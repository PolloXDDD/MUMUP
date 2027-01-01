; rewrite phase 1 decreases work
(set-option :timeout 5000)
(declare-const L Int)(declare-const R Int)(declare-const rest Int)
(declare-const parent Int)

(assert (> R 0))
(assert (<= 0 rest))
(assert (not (= (+ rest 2 R) (+ 1 rest 1 R))))
(check-sat)
