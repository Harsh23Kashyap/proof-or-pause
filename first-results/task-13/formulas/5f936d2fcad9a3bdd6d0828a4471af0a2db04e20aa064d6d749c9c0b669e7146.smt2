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
(let (($x85 (>= invalue_1 (- 2))))
(let (($x10 (not $x85)))
(let (($x20 (>= invalue_5 (- 2))))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x121 (not $x20)))
(let (($x88 (and $x10 $x121)))
(or $x88 (and $x85 $x121 $x63) (and $x20 $x10 $x97))))))))))
(check-sat)
