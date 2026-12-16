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
(let (($x114 (<= invalue_1 1)))
(let (($x47 (<= invalue_5 1)))
(let (($x89 (not $x47)))
(let (($x100 (and $x114 $x47)))
(let (($x67 (or (not (= 0 invalue_5)) (not (= 0 invalue_7)))))
(let (($x69 (not $x114)))
(or (and $x69 $x47 $x67) $x100 (and $x89 $x114 $x97))))))))))
(check-sat)
