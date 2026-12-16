; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x94 (<= 100 invalue_1)))
(let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x103 (<= 100 invalue_5)))
(or (and (not $x94) $x103 $x96) (and (not $x103) $x94 $x113) (and $x94 $x103)))))))
(check-sat)
