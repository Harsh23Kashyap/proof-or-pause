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
(let (($x51 (<= invalue_5 (- 1))))
(let (($x14 (<= invalue_1 (- 1))))
(let (($x105 (not $x14)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x91 (not $x51)))
(let (($x10 (and $x14 $x51)))
(or $x10 (and $x91 $x14 $x97) (and $x105 $x51 $x63))))))))))
(check-sat)
