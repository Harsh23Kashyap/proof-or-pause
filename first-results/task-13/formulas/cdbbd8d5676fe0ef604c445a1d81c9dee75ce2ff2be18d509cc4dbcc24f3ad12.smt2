; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x87 (<= 1000 invalue_5)))
(let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x71 (<= 1000 invalue_1)))
(or (and (not $x87) $x71 $x113) (and (not $x71) $x87 $x96) (and $x71 $x87)))))))
(check-sat)
