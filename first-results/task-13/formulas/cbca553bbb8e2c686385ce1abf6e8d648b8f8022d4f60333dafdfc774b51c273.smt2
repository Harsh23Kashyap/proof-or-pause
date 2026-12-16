; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x41 (<= invalue_7 (- 999))))
(let (($x47 (<= invalue_3 (- 999))))
(let (($x114 (and $x47 $x41)))
(let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x24 (not $x47)))
(let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x45 (not $x41)))
(or (and $x45 $x47 $x113) (and $x24 $x41 $x96) $x114)))))))))
(check-sat)
