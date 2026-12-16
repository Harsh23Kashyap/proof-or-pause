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
(let (($x111 (<= invalue_5 1000)))
(let (($x71 (not $x111)))
(let (($x14 (<= invalue_1 1000)))
(let (($x78 (not $x14)))
(let (($x90 (and $x78 $x71)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x111 $x78 $x97) $x90 (and $x14 $x71 $x63))))))))))
(check-sat)
