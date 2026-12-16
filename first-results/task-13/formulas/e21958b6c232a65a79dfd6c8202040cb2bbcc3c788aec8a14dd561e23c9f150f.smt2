; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x11 (>= invalue_5 0)))
(let (($x39 (not $x11)))
(let (($x81 (>= invalue_1 0)))
(let (($x37 (not $x81)))
(let (($x98 (and $x37 $x39)))
(let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x11 $x37 $x113) $x98 (and $x81 $x39 $x96))))))))))
(check-sat)
