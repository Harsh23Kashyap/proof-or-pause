; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x85 (= invalue_3 invalue_7)))
(and $x85 $x96))))
(check-sat)
