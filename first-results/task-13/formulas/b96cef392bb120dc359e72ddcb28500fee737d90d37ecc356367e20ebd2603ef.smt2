; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x93 (<= invalue_1 (- 999))))
(let (($x88 (<= invalue_5 (- 999))))
(let (($x87 (not $x88)))
(let (($x105 (and $x93 $x88)))
(let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x37 (not $x93)))
(or (and $x37 $x88 $x96) $x105 (and $x87 $x93 $x113))))))))))
(check-sat)
