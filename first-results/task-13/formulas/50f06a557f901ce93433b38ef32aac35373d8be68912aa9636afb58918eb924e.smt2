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
(let (($x20 (>= invalue_5 (- 999))))
(let (($x117 (not $x20)))
(let (($x59 (>= invalue_1 (- 999))))
(let (($x62 (not $x59)))
(let (($x88 (and $x62 $x117)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x20 $x62 $x97) $x88 (and $x59 $x117 $x63))))))))))
(check-sat)
