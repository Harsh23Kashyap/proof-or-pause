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
(let (($x24 (>= invalue_5 (- 999))))
(let (($x20 (not $x24)))
(let (($x29 (>= invalue_1 (- 999))))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x78 (not $x29)))
(let (($x56 (and $x78 $x20)))
(or $x56 (and $x24 $x78 $x97) (and $x29 $x20 $x63))))))))))
(check-sat)
