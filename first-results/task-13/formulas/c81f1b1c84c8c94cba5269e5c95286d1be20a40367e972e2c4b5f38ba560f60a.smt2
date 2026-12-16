; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x57 (<= invalue_5 5)))
(let (($x104 (<= invalue_1 5)))
(let (($x102 (and $x104 $x57)))
(let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x50 (not $x57)))
(let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x94 (not $x104)))
(or (and $x94 $x57 $x96) (and $x50 $x104 $x113) $x102)))))))))
(check-sat)
