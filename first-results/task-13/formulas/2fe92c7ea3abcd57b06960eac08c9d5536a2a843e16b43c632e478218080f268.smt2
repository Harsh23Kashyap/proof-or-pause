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
(let (($x110 (<= 999 invalue_7)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x66 (<= 999 invalue_3)))
(or (and (not $x110) $x66 $x97) (and $x66 $x110) (and (not $x66) $x110 $x63)))))))
(check-sat)
