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
(let (($x97 (<= invalue_5 100)))
(let (($x66 (not $x97)))
(let (($x60 (<= invalue_1 100)))
(let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x52 (not $x60)))
(let (($x93 (and $x52 $x66)))
(or $x93 (and $x97 $x52 $x113) (and $x60 $x66 $x96))))))))))
(check-sat)
