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
(let (($x75 (<= invalue_5 3)))
(let (($x55 (<= invalue_1 3)))
(let (($x94 (not $x55)))
(let (($x76 (and $x55 $x75)))
(let (($x116 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x77 (not $x75)))
(or (and $x77 $x55 $x116) $x76 (and $x94 $x75 $x60))))))))))
(check-sat)
