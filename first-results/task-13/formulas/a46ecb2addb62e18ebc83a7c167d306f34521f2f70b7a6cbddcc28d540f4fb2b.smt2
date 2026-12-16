; benchmark generated from python API
(set-info :status unknown)
(declare-fun invalue_5 () Int)
(declare-fun invalue_7 () Int)
(declare-fun invalue_3 () Int)
(declare-fun invalue_1 () Int)
(assert
 true)
(assert
 (let (($x57 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x94 (<= invalue_7 100)))
(let (($x79 (not $x94)))
(let (($x24 (<= invalue_3 100)))
(let (($x44 (not $x24)))
(let (($x104 (and $x94 $x44 (or (not (= 0 invalue_3)) (not (= 0 invalue_1))))))
(let (($x55 (and $x44 $x79)))
(or $x55 $x104 (and $x24 $x79 $x57))))))))))
(check-sat)
