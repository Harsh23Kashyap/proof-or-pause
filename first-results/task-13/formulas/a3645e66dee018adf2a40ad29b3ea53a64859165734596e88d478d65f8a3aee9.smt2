; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x88 (= invalue_1 invalue_5)))
(and $x88 (or (not (= 0 invalue_7)) (not (= 0 invalue_5))))))
(check-sat)
