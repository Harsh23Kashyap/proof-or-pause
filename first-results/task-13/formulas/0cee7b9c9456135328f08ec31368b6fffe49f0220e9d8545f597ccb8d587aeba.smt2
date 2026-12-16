; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(assert
 true)
(assert
 (let (($x36 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x101 (<= invalue_3 0)))
(let (($x71 (<= invalue_7 0)))
(let (($x51 (not $x71)))
(let (($x27 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x90 (not $x101)))
(let (($x70 (and $x101 $x71)))
(or $x70 (and $x90 $x71 $x27) (and $x51 $x101 $x36))))))))))
(check-sat)
