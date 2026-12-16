; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x60 (or (not (= 0 invalue_5)) (not (= 0 invalue_7)))))
(let (($x75 (<= invalue_5 (- 999))))
(let (($x62 (<= invalue_1 (- 999))))
(let (($x10 (not $x62)))
(let (($x116 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x12 (not $x75)))
(let (($x74 (and $x62 $x75)))
(or $x74 (and $x12 $x62 $x116) (and $x10 $x75 $x60))))))))))
(check-sat)
