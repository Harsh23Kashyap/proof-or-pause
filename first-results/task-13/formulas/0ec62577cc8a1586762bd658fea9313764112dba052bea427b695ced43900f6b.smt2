; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(assert
 true)
(assert
 (let (($x36 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x68 (<= 100 invalue_3)))
(let (($x27 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x83 (<= 100 invalue_7)))
(or (and $x68 $x83) (and (not $x68) $x83 $x27) (and (not $x83) $x68 $x36)))))))
(check-sat)
