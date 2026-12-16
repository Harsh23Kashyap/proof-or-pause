; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x100 (<= 1000 invalue_5)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x101 (<= 1000 invalue_1)))
(or (and $x101 $x100) (and (not $x100) $x101 $x97) (and (not $x101) $x100 $x63)))))))
(check-sat)
