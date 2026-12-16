; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x37 (<= invalue_7 (- 1))))
(let (($x12 (<= invalue_3 (- 1))))
(let (($x111 (not $x12)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x94 (not $x37)))
(let (($x67 (and $x12 $x37)))
(or $x67 (and $x94 $x12 $x97) (and $x111 $x37 $x63))))))))))
(check-sat)
