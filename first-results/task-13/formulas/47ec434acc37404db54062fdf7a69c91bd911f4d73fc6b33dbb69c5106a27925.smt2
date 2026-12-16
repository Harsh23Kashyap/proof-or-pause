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
(let (($x67 (>= invalue_7 0)))
(let (($x65 (not $x67)))
(let (($x14 (>= invalue_3 0)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x81 (not $x14)))
(let (($x69 (and $x81 $x65)))
(or $x69 (and $x67 $x81 $x97) (and $x14 $x65 $x63))))))))))
(check-sat)
