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
(let (($x44 (>= invalue_3 (- 999))))
(let (($x61 (not $x44)))
(let (($x57 (>= invalue_7 (- 999))))
(let (($x63 (or (not (= 0 invalue_7)) (not (= 0 invalue_5)))))
(let (($x64 (not $x57)))
(let (($x72 (and $x61 $x64)))
(or $x72 (and $x44 $x64 $x63) (and $x57 $x61 $x97))))))))))
(check-sat)
