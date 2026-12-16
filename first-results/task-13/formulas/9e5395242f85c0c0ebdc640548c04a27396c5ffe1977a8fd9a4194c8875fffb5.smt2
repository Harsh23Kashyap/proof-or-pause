; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(assert
 true)
(assert
 (let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x62 (>= invalue_3 (- 999))))
(let (($x88 (not $x62)))
(let (($x20 (>= invalue_7 (- 999))))
(let (($x67 (or (not (= 0 invalue_5)) (not (= 0 invalue_7)))))
(let (($x70 (not $x20)))
(let (($x12 (and $x88 $x70)))
(or $x12 (and $x62 $x70 $x67) (and $x20 $x88 $x97))))))))))
(check-sat)
