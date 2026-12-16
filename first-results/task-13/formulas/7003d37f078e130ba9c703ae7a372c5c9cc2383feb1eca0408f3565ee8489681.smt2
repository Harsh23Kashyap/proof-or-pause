; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x110 (>= invalue_5 2)))
(let (($x44 (not $x110)))
(let (($x95 (>= invalue_1 2)))
(let (($x120 (not $x95)))
(let (($x75 (and $x120 $x44)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x24 (and $x95 $x44 (or (not (= 0 invalue_7)) (not (= 0 invalue_5))))))
(or $x24 (and $x110 $x120 $x97) $x75)))))))))
(check-sat)
