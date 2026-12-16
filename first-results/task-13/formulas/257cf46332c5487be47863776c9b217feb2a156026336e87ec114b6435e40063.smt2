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
(let (($x37 (>= invalue_1 3)))
(let (($x75 (not $x37)))
(let (($x67 (>= invalue_5 3)))
(let (($x15 (not $x67)))
(let (($x84 (and $x75 $x15)))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(or (and $x37 $x15 $x63) $x84 (and $x67 $x75 $x97))))))))))
(check-sat)
