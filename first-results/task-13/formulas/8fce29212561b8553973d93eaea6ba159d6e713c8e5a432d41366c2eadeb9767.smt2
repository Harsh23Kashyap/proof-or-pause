; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(assert
 true)
(assert
 (let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x10 (<= 999 invalue_1)))
(let (($x118 (<= 999 invalue_5)))
(let (($x46 (and (not $x10) $x118 (or (not (= 0 invalue_5)) (not (= 0 invalue_7))))))
(or (and $x10 $x118) $x46 (and (not $x118) $x10 $x97)))))))
(check-sat)
