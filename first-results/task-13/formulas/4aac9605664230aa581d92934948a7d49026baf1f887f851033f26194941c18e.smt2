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
(let (($x77 (<= 999 invalue_3)))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x20 (<= 999 invalue_7)))
(or (and (not $x77) $x20 $x63) (and $x77 $x20) (and (not $x20) $x77 $x97)))))))
(check-sat)
