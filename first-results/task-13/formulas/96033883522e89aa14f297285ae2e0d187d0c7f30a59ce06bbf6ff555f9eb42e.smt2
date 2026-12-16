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
(let (($x118 (<= invalue_5 (- 2))))
(let (($x57 (<= invalue_1 (- 2))))
(let (($x61 (not $x57)))
(let (($x60 (and $x57 $x118)))
(let (($x97 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x101 (not $x118)))
(or (and $x101 $x57 $x97) $x60 (and $x61 $x118 $x67))))))))))
(check-sat)
