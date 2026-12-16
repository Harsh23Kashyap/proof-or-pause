; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x115 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x89 (>= invalue_5 1)))
(let (($x37 (not $x89)))
(let (($x99 (>= invalue_1 1)))
(let (($x74 (not $x99)))
(let (($x58 (and $x74 $x37)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x89 $x74 $x97) $x58 (and $x99 $x37 $x115))))))))))
(check-sat)
