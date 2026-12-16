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
(let (($x57 (<= 50 invalue_3)))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x100 (<= 50 invalue_7)))
(or (and (not $x57) $x100 $x63) (and $x57 $x100) (and (not $x100) $x57 $x97)))))))
(check-sat)
