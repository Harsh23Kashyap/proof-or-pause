; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x84 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x61 (>= invalue_7 (- 2))))
(let (($x62 (not $x61)))
(let (($x96 (>= invalue_3 (- 2))))
(let (($x116 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x39 (not $x96)))
(let (($x101 (and $x39 $x62)))
(or $x101 (and $x61 $x39 $x116) (and $x96 $x62 $x84))))))))))
(check-sat)
