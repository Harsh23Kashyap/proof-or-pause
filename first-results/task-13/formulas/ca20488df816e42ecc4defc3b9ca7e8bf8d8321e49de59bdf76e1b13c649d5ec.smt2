; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_1 () Int)
(declare-fun invalue_3 () Int)
(assert
 true)
(assert
 (let (($x96 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x50 (>= invalue_5 (- 20))))
(let (($x86 (not $x50)))
(let (($x52 (>= invalue_1 (- 20))))
(let (($x93 (not $x52)))
(let (($x79 (and $x93 $x86)))
(let (($x113 (or (not (= 0 invalue_1)) (not (= 0 invalue_3)))))
(or (and $x50 $x93 $x113) $x79 (and $x52 $x86 $x96))))))))))
(check-sat)
