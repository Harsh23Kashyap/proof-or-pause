; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x15 (<= 100 invalue_7)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x98 (<= 100 invalue_3)))
(or (and (not $x15) $x98 $x97) (and $x98 $x15) (and (not $x98) $x15 $x63)))))))
(check-sat)
