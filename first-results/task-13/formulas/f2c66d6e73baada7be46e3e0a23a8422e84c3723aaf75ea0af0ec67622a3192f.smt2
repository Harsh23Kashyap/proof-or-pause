; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x116 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x93 (<= invalue_1 2)))
(let (($x47 (<= invalue_5 2)))
(let (($x20 (not $x47)))
(let (($x84 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x119 (not $x93)))
(let (($x71 (and $x93 $x47)))
(or $x71 (and $x119 $x47 $x84) (and $x20 $x93 $x116))))))))))
(check-sat)
