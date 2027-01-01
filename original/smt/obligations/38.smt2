; unifiedDecision result independent of reduction
(declare-const test Bool)(declare-const original Bool)

(assert (not (= (ite test original original) original)))
(check-sat)
