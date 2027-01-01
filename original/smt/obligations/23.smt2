; rewrite phase 0 decreases work
(set-option :timeout 5000)
(declare-const L Int)(declare-const R Int)(declare-const rest Int)
(declare-const parent Int)

(assert (> L 0))
(assert (> R 0))
(assert (<= 0 rest))
(assert (= parent (+ 3 L R)))
(assert (not (= (+ rest parent) (+ 1 rest (+ 2 R) L))))
(check-sat)
