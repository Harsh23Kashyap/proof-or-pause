; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x103 (<= 50 invalue_1)))
(let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x106 (<= 50 invalue_5)))
(or (and $x103 $x106) (and (not $x103) $x106 $x96) (and (not $x106) $x103 $x113)))))))
(check-sat)
