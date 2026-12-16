; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x78 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x15 (= invalue_3 invalue_7)))
(and $x15 $x78))))
(check-sat)
