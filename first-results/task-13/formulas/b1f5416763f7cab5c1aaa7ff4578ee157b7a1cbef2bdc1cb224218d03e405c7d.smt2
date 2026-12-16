; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x109 (>= invalue_5 2)))
(let (($x37 (not $x109)))
(let (($x71 (>= invalue_1 2)))
(let (($x85 (not $x71)))
(let (($x92 (and $x85 $x37)))
(let (($x50 (and $x71 $x37 (or (not (= 0 invalue_7)) (not (= 0 invalue_5))))))
(let (($x12 (and $x109 $x85 (or (not (= 0 invalue_1)) (not (= 0 invalue_3))))))
(or $x12 $x50 $x92)))))))))
(check-sat)
