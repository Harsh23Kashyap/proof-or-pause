; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_5 () Int)
(assert
 true)
(assert
 (let (($x116 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x101 (= invalue_1 invalue_5)))
(and $x101 $x116))))
(check-sat)
