; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x110 (<= invalue_7 (- 20))))
(let (($x93 (<= invalue_3 (- 20))))
(let (($x114 (and $x93 $x110)))
(let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x41 (not $x93)))
(let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x84 (not $x110)))
(or (and $x84 $x93 $x113) (and $x41 $x110 $x96) $x114)))))))))
(check-sat)
