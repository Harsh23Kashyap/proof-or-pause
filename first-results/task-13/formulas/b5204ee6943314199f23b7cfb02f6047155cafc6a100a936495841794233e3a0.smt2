; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x95 (<= invalue_7 999)))
(let (($x57 (not $x95)))
(let (($x10 (<= invalue_3 999)))
(let (($x103 (not $x10)))
(let (($x101 (and $x103 $x57)))
(let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x95 $x103 $x113) (and $x10 $x57 $x96) $x101)))))))))
(check-sat)
