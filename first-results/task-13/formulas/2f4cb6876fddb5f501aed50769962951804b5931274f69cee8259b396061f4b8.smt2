; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x117 (<= invalue_5 0)))
(let (($x61 (<= invalue_1 0)))
(let (($x108 (and $x61 $x117)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x69 (not $x117)))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x71 (not $x61)))
(or (and $x71 $x117 $x63) (and $x69 $x61 $x97) $x108)))))))))
(check-sat)
