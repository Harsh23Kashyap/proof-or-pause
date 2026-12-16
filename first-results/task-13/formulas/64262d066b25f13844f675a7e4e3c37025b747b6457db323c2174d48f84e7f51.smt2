; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x117 (<= invalue_5 999)))
(let (($x112 (not $x117)))
(let (($x113 (<= invalue_1 999)))
(let (($x92 (not $x113)))
(let (($x67 (and $x92 $x112)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x117 $x92 $x97) $x67 (and $x113 $x112 $x63))))))))))
(check-sat)
