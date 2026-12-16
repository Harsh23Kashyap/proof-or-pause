; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x84 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x47 (<= invalue_5 1000)))
(let (($x105 (not $x47)))
(let (($x98 (<= invalue_1 1000)))
(let (($x20 (not $x98)))
(let (($x78 (and $x20 $x105)))
(let (($x116 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(or (and $x47 $x20 $x116) $x78 (and $x98 $x105 $x84))))))))))
(check-sat)
