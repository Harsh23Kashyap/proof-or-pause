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
(let (($x51 (>= invalue_3 1)))
(let (($x109 (not $x51)))
(let (($x112 (>= invalue_7 1)))
(let (($x115 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x101 (not $x112)))
(let (($x24 (and $x109 $x101)))
(or $x24 (and $x51 $x101 $x115) (and $x112 $x109 $x97))))))))))
(check-sat)
