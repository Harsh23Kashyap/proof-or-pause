; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_5 () Int)
(assert
 true)
(assert
 (let (($x104 (<= invalue_7 (- 2))))
(let (($x11 (<= invalue_3 (- 2))))
(let (($x111 (and $x11 $x104)))
(let (($x36 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(let (($x64 (not $x104)))
(let (($x27 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x10 (not $x11)))
(or (and $x10 $x104 $x27) (and $x64 $x11 $x36) $x111)))))))))
(check-sat)
