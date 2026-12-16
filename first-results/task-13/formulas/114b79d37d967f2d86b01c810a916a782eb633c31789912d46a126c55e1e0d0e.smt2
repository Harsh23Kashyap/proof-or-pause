; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x27 (<= invalue_5 (- 1))))
(let (($x37 (<= invalue_1 (- 1))))
(let (($x92 (and $x37 $x27)))
(let (($x20 (not $x27)))
(let (($x59 (and $x20 $x37 (or (not (= 0 invalue_1)) (not (= 0 invalue_3))))))
(let (($x15 (not $x37)))
(let (($x12 (and $x15 $x27 (or (not (= 0 invalue_7)) (not (= 0 invalue_5))))))
(or $x12 $x59 $x92)))))))))
(check-sat)
