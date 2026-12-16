; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x13 (<= invalue_5 50)))
(let (($x14 (not $x13)))
(let (($x11 (<= invalue_1 50)))
(let (($x45 (and $x11 $x14 (or (not (= 0 invalue_7)) (not (= 0 invalue_5))))))
(let (($x12 (not $x11)))
(let (($x24 (and $x13 $x12 (or (not (= 0 invalue_1)) (not (= 0 invalue_3))))))
(let (($x15 (and $x12 $x14)))
(or $x15 $x24 $x45)))))))))
(check-sat)
