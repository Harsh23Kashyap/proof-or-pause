; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x65 (<= invalue_1 2)))
(let (($x69 (<= invalue_5 2)))
(let (($x24 (not $x69)))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x98 (not $x65)))
(let (($x67 (and $x65 $x69)))
(or $x67 (and $x98 $x69 $x63) (and $x24 $x65 $x97))))))))))
(check-sat)
