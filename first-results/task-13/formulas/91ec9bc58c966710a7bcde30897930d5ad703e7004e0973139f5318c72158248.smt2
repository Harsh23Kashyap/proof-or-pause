; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x67 (or (not (= 0 invalue_5)) (not (= 0 invalue_7)))))
(let (($x85 (>= invalue_5 5)))
(let (($x115 (not $x85)))
(let (($x37 (>= invalue_1 5)))
(let (($x12 (not $x37)))
(let (($x74 (and $x12 $x115)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x85 $x12 $x97) $x74 (and $x37 $x115 $x67))))))))))
(check-sat)
