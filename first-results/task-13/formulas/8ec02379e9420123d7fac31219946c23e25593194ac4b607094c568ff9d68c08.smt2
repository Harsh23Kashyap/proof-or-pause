; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x100 (= invalue_3 invalue_7)))
(and $x100 $x97))))
(check-sat)
