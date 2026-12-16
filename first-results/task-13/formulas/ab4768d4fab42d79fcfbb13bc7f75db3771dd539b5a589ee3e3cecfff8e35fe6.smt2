; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x78 (or (not (= 0 invalue_3)) (not (= 0 invalue_1)))))
(let (($x116 (>= invalue_1 (- 1))))
(let (($x112 (not $x116)))
(let (($x71 (>= invalue_5 (- 1))))
(let (($x85 (not $x71)))
(let (($x100 (and $x112 $x85)))
(let (($x58 (and $x116 $x85 (or (not (= 0 invalue_5)) (not (= 0 invalue_7))))))
(or $x58 $x100 (and $x71 $x112 $x78))))))))))
(check-sat)
